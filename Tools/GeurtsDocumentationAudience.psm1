# Version: 2.0.7
Set-StrictMode -Version Latest
$script:ValidatedRegistryManifest = $null
$script:ValidatedRegistryJson = $null

# Registry parsing is shared by the reader and source validator. No legacy fallback:
# released God table consumers need a coordinated owner release before publication.
function Get-GeurtsLocalPackageFile {
    param([string]$Root, [string]$Relative)
    if ($Relative -cnotmatch '^(?:[A-Za-z0-9_.-]+/)*[A-Za-z0-9_.-]+$') { throw "Unsafe package path: $Relative" }
    $segments = $Relative.Split('/')
    foreach ($segment in $segments) {
        if ($segment -in @('.', '..') -or $segment.EndsWith('.') -or
            $segment -match '^(?i:con|prn|aux|nul|com[1-9]|lpt[1-9])(?:\.|$)') { throw "Unsafe package path: $Relative" }
    }
    $current = [IO.Path]::GetFullPath($Root)
    $attributes = [IO.File]::GetAttributes($current)
    if (($attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Linked documentation roots are not supported.' }
    foreach ($segment in $segments) {
        $current = [IO.Path]::Combine($current, $segment)
        $attributes = [IO.File]::GetAttributes($current)
        if (($attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Linked documentation paths are not supported.' }
    }
    if (($attributes -band [IO.FileAttributes]::Directory) -ne 0) { throw 'A documentation file was expected.' }
    return $current
}

function Assert-GeurtsRegistryProperties {
    param($Value, [string[]]$Names)
    if ($null -eq $Value -or $Value -isnot [pscustomobject]) { throw 'Registry object expected.' }
    $properties = $Value.PSObject.Properties
    if (@($properties).Count -ne $Names.Count) { throw 'Missing or unsupported registry fields.' }
    foreach ($name in $Names) {
        $property = $properties[$name]
        if ($null -eq $property -or $property.Name -cne $name) { throw 'Missing or unsupported registry fields.' }
    }
}

function Read-GeurtsDocumentationRegistry {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$RepositoryRoot)
    $relative = 'GeurtsTechniques/GeurtsDocumentationRegistry.json'
    $manifest = [IO.File]::ReadAllText((Get-GeurtsLocalPackageFile $RepositoryRoot 'AGENTS.md'))
    $declaration = '<!-- GEURTS-REGISTRY: ' + $relative + ' -->'
    if ([regex]::Matches($manifest, [regex]::Escape($declaration)).Count -ne 1 -or
        [regex]::Matches($manifest, 'GEURTS-REGISTRY:').Count -ne 1 -or
        $manifest -match 'GEURTS-(?:PACKAGE-FILES|READ-SECTIONS):') { throw 'Missing, duplicate or conflicting registry format declaration.' }
    $version = [regex]::Matches($manifest, '(?m)^\*\*Version:\*\*[ \t]+((?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*))[ \t]*\r?$')
    if ($version.Count -ne 1) { throw 'AGENTS.md must declare exactly one package version.' }
    $json = [IO.File]::ReadAllText((Get-GeurtsLocalPackageFile $RepositoryRoot $relative))
    # Cache only successful structural validation for identical raw inputs. Read
    # and resolve both paths on every call; timestamps cannot hide changed bytes
    # or junctions. Parse a fresh result so callers cannot mutate cached authority.
    if ($manifest -ceq $script:ValidatedRegistryManifest -and $json -ceq $script:ValidatedRegistryJson) {
        return ($json | ConvertFrom-Json -ErrorAction Stop)
    }
    # ConvertFrom-Json in Windows PowerShell silently accepts duplicate properties.
    # Inspect decoded object keys first, including escaped and case-variant aliases.
    $objects = [System.Collections.Generic.Stack[object]]::new()
    foreach ($token in [regex]::Matches($json, '"(?:[^"\\]|\\.)*"|[{}\[\]]')) {
        if ($token.Value -ceq '{') {
            $objects.Push(([System.Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)))
        }
        elseif ($token.Value -ceq '[') { $objects.Push($null) }
        elseif ($token.Value -in @('}', ']')) {
            if ($objects.Count -eq 0) { throw 'Malformed registry JSON.' }
            [void]$objects.Pop()
        }
        else {
            $after = $token.Index + $token.Length
            while ($after -lt $json.Length -and [char]::IsWhiteSpace($json[$after])) { $after++ }
            if ($after -lt $json.Length -and $json[$after] -eq [char]':') {
                if ($objects.Count -eq 0 -or $null -eq $objects.Peek()) { throw 'Malformed registry object.' }
                # Ordinary keys need no separate JSON parser invocation. Decode
                # escaped keys so aliases still cannot evade duplicate detection.
                $key = if ($token.Value.IndexOf([char]92) -lt 0) { $token.Value.Substring(1, $token.Length - 2) }
                    else { @(('[' + $token.Value + ']') | ConvertFrom-Json)[0] }
                if (-not $objects.Peek().Add([string]$key)) { throw "Duplicate registry JSON property: $key" }
            }
        }
    }
    if ($objects.Count -ne 0) { throw 'Malformed registry JSON.' }
    $registry = $json | ConvertFrom-Json -ErrorAction Stop
    Assert-GeurtsRegistryProperties $registry @('schemaVersion', 'packageVersion', 'files', 'controlledSections')
    if ($registry.schemaVersion -isnot [string] -or $registry.schemaVersion -cne '1.0.0') { throw 'Unsupported documentation registry schema.' }
    if ($registry.packageVersion -isnot [string] -or $registry.packageVersion -cne $version[0].Groups[1].Value) { throw 'Registry package version differs from the same-copy AGENTS.md.' }
    if ($registry.files -isnot [array] -or $registry.files.Count -eq 0 -or $registry.controlledSections -isnot [array]) { throw 'Registry files and controlledSections must be arrays.' }
    $paths = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    foreach ($file in $registry.files) {
        Assert-GeurtsRegistryProperties $file @('path', 'version', 'role')
        if ($file.path -isnot [string] -or $file.path -cnotmatch '^(?:[A-Za-z0-9_.-]+/)*[A-Za-z0-9_.-]+$') { throw 'Unsafe registry file path.' }
        foreach ($segment in $file.path.Split('/')) {
            if ($segment -in @('.', '..') -or $segment.EndsWith('.') -or
                $segment -match '^(?i:con|prn|aux|nul|com[1-9]|lpt[1-9])(?:\.|$)') { throw 'Unsafe registry file path.' }
        }
        if (-not $paths.Add($file.path)) { throw "Duplicate registry path: $($file.path)" }
        if ($file.version -isnot [string] -or $file.version -cnotmatch '^(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)(?:\.(?:0|[1-9][0-9]*))?$' -or
            $file.role -isnot [string] -or [string]::IsNullOrWhiteSpace($file.role)) { throw 'Invalid registry file version or role.' }
    }
    foreach ($required in @('AGENTS.md', $relative)) {
        $record = @($registry.files | Where-Object { $_.path -ceq $required })
        if ($record.Count -ne 1 -or $record[0].version -cne $registry.packageVersion) { throw "Missing or mismatched registry bootstrap record: $required" }
    }
    $keys = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $headings = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    $protected = @('AGENTS.md', 'AI_READ_FIRST.md', 'GeurtsTechniqueManifest.md', 'GeurtsTechniques/GeurtsAgentTechnique.md', 'GeurtsTechniques/GeurtsGitIgnoreTechnique.md', 'GeurtsTechniques/GeurtsGitAttributesTechnique.md')
    $registeredPaths = @($registry.files.path)
    foreach ($section in $registry.controlledSections) {
        Assert-GeurtsRegistryProperties $section @('document', 'id', 'heading', 'whenRequired')
        if ($section.document -isnot [string] -or $section.document -cnotin $registeredPaths -or
            -not $section.document.EndsWith('.md', [StringComparison]::Ordinal) -or $section.document -cin $protected -or
            $section.document.StartsWith('Tools/AIAgentInstructionTemplates/', [StringComparison]::Ordinal)) { throw 'Controlled section must belong to registered, non-protected Markdown.' }
        if ($section.id -isnot [string] -or $section.id -cnotmatch '^[a-z][a-z0-9]*(?:_[a-z0-9]+)*$' -or $section.id -ceq 'core' -or
            -not $keys.Add($section.document + '|' + $section.id)) { throw 'Invalid or duplicate controlled-section ID.' }
        if ($section.heading -isnot [string] -or [string]::IsNullOrWhiteSpace($section.heading) -or
            $section.whenRequired -isnot [string] -or [string]::IsNullOrWhiteSpace($section.whenRequired) -or
            -not $headings.Add($section.document + '|' + $section.heading)) { throw 'Empty condition or ambiguous controlled heading.' }
    }
    $script:ValidatedRegistryManifest = $manifest
    $script:ValidatedRegistryJson = $json
    return $registry
}

function ConvertTo-GeurtsAudienceText {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][AllowEmptyString()][string]$Text,
        [ValidateSet('GameUse', 'ForgeDevelopment')][string]$Mode = 'GameUse',
        [switch]$IncludeHuman
    )

    $audiences = @('AI-READ', 'HUMAN-ONLY', 'FORGE-DEVELOPMENT-ONLY')
    $fileAudience = 'AI-READ'
    $sectionAudience = $null
    $fileTagSeen = $false
    $contentSeen = $false
    $fenceCharacter = $null
    $fenceLength = 0
    $skippedLines = 0
    $result = New-Object System.Text.StringBuilder
    $sourceLines = New-Object 'System.Collections.Generic.List[int]'
    $lineNumber = 0
    $lineEndings = [char[]]("`r`n")

    # Keep original line endings and literal fenced payloads. Tags must stand alone.
    foreach ($match in [regex]::Matches($Text, '[^\r\n]*(?:\r\n|\n|\r|$)')) {
        if ($match.Length -eq 0) { continue }
        $lineNumber++
        $sourceLine = $match.Value
        $line = $sourceLine.TrimEnd($lineEndings)
        if ($null -eq $fenceCharacter) {
            if ($line.Contains('<!--')) {
                if ($line -cmatch '^<!-- GEURTS-AUDIENCE: ([A-Z-]+) -->$') {
                    if ($fileTagSeen -or $contentSeen -or $null -ne $sectionAudience) {
                        throw "Line ${lineNumber}: the file audience tag must occur once, before content."
                    }
                    $fileAudience = $Matches[1]
                    if ($fileAudience -cnotin $audiences) { throw "Line ${lineNumber}: unknown audience '$fileAudience'." }
                    $fileTagSeen = $true
                    continue
                }
                if ($line -cmatch '^<!-- GEURTS-SECTION:BEGIN ([A-Z-]+) -->$') {
                    if ($null -ne $sectionAudience) { throw "Line ${lineNumber}: audience sections cannot nest." }
                    $sectionAudience = $Matches[1]
                    if ($sectionAudience -cnotin $audiences) { throw "Line ${lineNumber}: unknown audience '$sectionAudience'." }
                    $contentSeen = $true
                    continue
                }
                if ($line -ceq '<!-- GEURTS-SECTION:END -->') {
                    if ($null -eq $sectionAudience) { throw "Line ${lineNumber}: section end has no matching begin." }
                    $sectionAudience = $null
                    continue
                }
                if ($line -match '<!--\s*GEURTS-(?:AUDIENCE|SECTION)') {
                    throw "Line ${lineNumber}: malformed audience tag."
                }
            }
            if ($line -match '^ {0,3}(`{3,}|~{3,})(.*)$') {
                $delimiter = $Matches[1]
                $info = $Matches[2]
                if ($delimiter[0] -ne [char]96 -or -not $info.Contains([string][char]96)) {
                    $fenceCharacter = $delimiter[0]
                    $fenceLength = $delimiter.Length
                }
            }
        }
        elseif ($line -match '^ {0,3}(`{3,}|~{3,})\s*$') {
            $delimiter = $Matches[1]
            if ($delimiter[0] -eq $fenceCharacter -and $delimiter.Length -ge $fenceLength) {
                $fenceCharacter = $null
            }
        }

        if (-not [string]::IsNullOrWhiteSpace($line)) { $contentSeen = $true }
        $audience = if ($null -ne $sectionAudience) { $sectionAudience } else { $fileAudience }
        $include = $audience -ceq 'AI-READ' -or
            ($audience -ceq 'FORGE-DEVELOPMENT-ONLY' -and $Mode -eq 'ForgeDevelopment') -or
            ($audience -ceq 'HUMAN-ONLY' -and $IncludeHuman)
        if ($include) {
            [void]$result.Append($sourceLine)
            [void]$sourceLines.Add($lineNumber)
        }
        else { $skippedLines++ }
    }
    if ($null -ne $sectionAudience) { throw 'Unclosed audience section; no filtered content returned.' }
    if ($null -ne $fenceCharacter) { throw 'Unclosed Markdown fence; audience boundaries cannot be verified.' }

    [pscustomobject]@{
        Content = $result.ToString()
        FileAudience = $fileAudience
        HasFileTag = $fileTagSeen
        SourceCharacters = $Text.Length
        ReturnedCharacters = $result.Length
        SkippedLines = $skippedLines
        SourceLines = $sourceLines.ToArray()
    }
}

# Apply the same relative Markdown selection rules to individual and batch reads.
function Get-GeurtsDocumentationPath([string]$Document) {
    $relative = $Document.Replace('\', '/')
    if ($relative -notmatch '^(?:[A-Za-z0-9_-]+/)*[A-Za-z0-9_.-]+\.md$' -or
        @($relative.Split('/') | Where-Object { $_ -in @('.', '..') }).Count -gt 0) {
        throw 'Document must be a relative Markdown path listed in the AGENTS-owned package registry.'
    }
    return $relative
}

function Read-GeurtsAudienceDocument {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$RepositoryRoot,
        [Parameter(Mandatory)][string]$Document,
        [ValidateSet('GameUse', 'ForgeDevelopment')][string]$Mode = 'GameUse',
        [switch]$IncludeHuman,
        [string[]]$Sections,
        [switch]$Preview
    )
    # This reader never discovers project files or follows paths outside this package.
    $root = [System.IO.Path]::GetFullPath($RepositoryRoot)
    $relative = Get-GeurtsDocumentationPath $Document
    $registry = Read-GeurtsDocumentationRegistry -RepositoryRoot $root
    $record = @($registry.files | Where-Object { $_.path -ceq $relative })
    if ($record.Count -ne 1) { throw "Document is not registered in this package: $relative" }
    $text = [System.IO.File]::ReadAllText((Get-GeurtsLocalPackageFile $root $relative))
    $audienceRead = ConvertTo-GeurtsAudienceText -Text $text -Mode $Mode -IncludeHuman:$IncludeHuman
    Get-GeurtsRegisteredDocumentResult -Registry $registry -Record $record[0] -Text $text -AudienceRead $audienceRead -Sections $Sections -Preview:$Preview
}

# Resolve section boundaries from the same source used by the audience parser.
function Get-GeurtsRegisteredDocumentResult {
    param($Registry, $Record, [AllowEmptyString()][string]$Text, $AudienceRead, [string[]]$Sections, [switch]$Preview)
    $relative = $Record.path
    if ($relative -ceq 'AGENTS.md' -and $audienceRead.SkippedLines -gt 0) { throw 'AGENTS.md must be read in full; startup rules cannot be audience-filtered.' }
    $sectionRead = Select-GeurtsDocumentSections -SectionRecords @($registry.controlledSections) -Document $relative -Source $text -Content $audienceRead.Content -SourceLines $audienceRead.SourceLines -Sections $Sections -Preview:$Preview
    [pscustomobject]@{
        Content = $sectionRead.Content
        FileAudience = $audienceRead.FileAudience
        HasFileTag = $audienceRead.HasFileTag
        SourceCharacters = $audienceRead.SourceCharacters
        ReturnedCharacters = $sectionRead.Content.Length
        ReadingCharacters = $sectionRead.ReadingCharacters
        FullAudienceCharacters = $audienceRead.ReturnedCharacters
        SkippedLines = $audienceRead.SkippedLines
        SkippedSections = $sectionRead.SkippedSections
        PreviewOnly = [bool]$Preview
        Headings = $sectionRead.Headings
        DocumentMetadata = [pscustomobject]@{ path = $Record.path; version = $Record.version; role = $Record.role;
            controlledSections = @($registry.controlledSections | Where-Object { $_.document -ceq $relative }) }
        PackageVersion = $registry.packageVersion
        RegistrySchemaVersion = $registry.schemaVersion
    }
}

# Check audience syntax and metadata-only previews from one read of each registered Markdown file.
function Get-GeurtsDocumentationSourceChecks {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$RepositoryRoot)
    $root = [System.IO.Path]::GetFullPath($RepositoryRoot)
    $registry = Read-GeurtsDocumentationRegistry -RepositoryRoot $root
    $documents = @($registry.files | Where-Object { $_.path.EndsWith('.md') } | Sort-Object path)
    $audienceFailures = [System.Collections.Generic.List[string]]::new()
    $previewFailures = [System.Collections.Generic.List[string]]::new()
    foreach ($record in $documents) {
        $relative = $record.path
        try {
            $null = Get-GeurtsDocumentationPath $relative
            $source = [System.IO.File]::ReadAllText((Get-GeurtsLocalPackageFile $root $relative))
            # Audience and fence syntax is checked before mode filtering decides which lines to return.
            $audienceRead = ConvertTo-GeurtsAudienceText -Text $source -Mode ForgeDevelopment -IncludeHuman
        }
        catch {
            $failure = "$($relative): $($_.Exception.Message)"
            $audienceFailures.Add($failure)
            $previewFailures.Add($failure)
            continue
        }

        if (-not $relative.StartsWith('Tools/AIAgentInstructionTemplates/') -and -not $audienceRead.HasFileTag) {
            $audienceFailures.Add("$($relative): Documentation requires an explicit file audience tag.")
        }
        elseif ($relative -ieq 'AGENTS.md') {
            # Startup rules must remain visible in GameUse, the most restrictive mode.
            $startupRead = ConvertTo-GeurtsAudienceText -Text $source -Mode GameUse
            if ($startupRead.FileAudience -cne 'AI-READ' -or $startupRead.SkippedLines -gt 0) {
                $audienceFailures.Add("$($relative): AGENTS.md must remain completely AI-readable.")
            }
        }

        try {
            $preview = Get-GeurtsRegisteredDocumentResult -Registry $registry -Record $record -Text $source -AudienceRead $audienceRead -Preview
            if (-not $preview.PreviewOnly -or $preview.Content.Length -ne 0 -or $preview.ReturnedCharacters -ne 0) {
                throw 'Preview must return metadata only.'
            }
        }
        catch { $previewFailures.Add("$($relative): $($_.Exception.Message)") }
    }
    [pscustomobject]@{ AudienceFailures = $audienceFailures.ToArray(); PreviewFailures = $previewFailures.ToArray() }
}

# Keep the preview-only failure stream available to existing callers.
function Get-GeurtsDocumentationPreviewFailures {
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$RepositoryRoot)
    (Get-GeurtsDocumentationSourceChecks -RepositoryRoot $RepositoryRoot).PreviewFailures
}

# Scan top-level H1/H2 boundaries in the source; H3-H6 remain within their parent.
# Setext candidates are conservative so ambiguous prose cannot hide required rules.
function Get-GeurtsHeadingParts {
    param([AllowEmptyString()][string]$Text)
    $parts = New-Object 'System.Collections.Generic.List[object]'
    $fenceCharacter = $null
    $fenceLength = 0
    $lineNumber = 0
    $paragraph = New-Object 'System.Collections.Generic.List[string]'
    $paragraphStart = 0
    $paragraphLine = 0
    foreach ($lineMatch in [regex]::Matches($Text, '[^\r\n]*(?:\r\n|\n|\r|$)')) {
        if ($lineMatch.Length -eq 0) { continue }
        $lineNumber++
        $line = $lineMatch.Value.TrimEnd([char[]]"`r`n")
        if ($null -eq $fenceCharacter) {
            if ($line -match '^ {0,3}(`{3,}|~{3,})(.*)$') {
                $delimiter = $Matches[1]
                $info = $Matches[2]
                if ($delimiter[0] -ne [char]96 -or -not $info.Contains([string][char]96)) {
                    $fenceCharacter = $delimiter[0]
                    $fenceLength = $delimiter.Length
                    $paragraph.Clear()
                    continue
                }
            }
            if ($line -cmatch '^ {0,3}(#{1,6})([ \t].*|)$') {
                $level = $Matches[1].Length
                $heading = [regex]::Replace($Matches[2], '[ \t]+#+[ \t]*$', '').Trim([char[]]" `t")
                if ($level -le 2) {
                    [void]$parts.Add([pscustomobject]@{ Heading = $heading; Level = $level; Start = $lineMatch.Index; Line = $lineNumber })
                }
                $paragraph.Clear()
            }
            elseif ($paragraph.Count -gt 0 -and $line -cmatch '^ {0,3}(=+|-+)[ \t]*$') {
                $level = if ($Matches[1][0] -eq [char]'=') { 1 } else { 2 }
                [void]$parts.Add([pscustomobject]@{ Heading = ($paragraph.ToArray() -join "`n"); Level = $level; Start = $paragraphStart; Line = $paragraphLine })
                $paragraph.Clear()
            }
            elseif ([string]::IsNullOrWhiteSpace($line) -or
                $line -match '^ {0,3}(?:>|<|[-+*](?:[ \t]|$)|[0-9]{1,9}[.)](?:[ \t]|$)|(?:\*[ \t]*){3,}$|(?:_[ \t]*){3,}$|(?:-[ \t]*){3,}$)') {
                $paragraph.Clear()
            }
            elseif ($paragraph.Count -gt 0 -or $line -notmatch '^(?: {4}| *\t)') {
                if ($paragraph.Count -eq 0) {
                    $paragraphStart = $lineMatch.Index
                    $paragraphLine = $lineNumber
                }
                [void]$paragraph.Add($line.Trim([char[]]" `t"))
            }
        }
        elseif ($line -match '^ {0,3}(`{3,}|~{3,})\s*$') {
            $delimiter = $Matches[1]
            if ($delimiter[0] -eq $fenceCharacter -and $delimiter.Length -ge $fenceLength) { $fenceCharacter = $null }
        }
    }
    $parts.ToArray()
}

# Only the AGENTS-owned registry may make a section conditional. Untabled content stays required.
function Select-GeurtsDocumentSections {
    param([object[]]$SectionRecords, [string]$Document, [string]$Source, [AllowEmptyString()][string]$Content, [int[]]$SourceLines, [string[]]$Sections, [switch]$Preview)
    $protectedPaths = @('AGENTS.md', 'AI_READ_FIRST.md', 'GeurtsTechniqueManifest.md',
        'GeurtsTechniques/GeurtsAgentTechnique.md', 'GeurtsTechniques/GeurtsGitIgnoreTechnique.md',
        'GeurtsTechniques/GeurtsGitAttributesTechnique.md')
    $protected = $Document -cin $protectedPaths -or $Document.StartsWith('Tools/AIAgentInstructionTemplates/', [System.StringComparison]::Ordinal)
    if ($Sections -and $protected) { throw 'Bootstrap files and exact installer payloads do not support partial reading.' }
    $idToHeading = New-Object 'System.Collections.Generic.Dictionary[string,string]' ([System.StringComparer]::Ordinal)
    $headingToId = New-Object 'System.Collections.Generic.Dictionary[string,string]' ([System.StringComparer]::Ordinal)
    $conditions = @{}
    foreach ($record in $SectionRecords) {
        if ($record.document -ceq $Document) {
            $idToHeading.Add($record.id, $record.heading)
            $headingToId.Add($record.heading, $record.id)
            $conditions[$record.id] = $record.whenRequired
        }
    }
    $rawParts = @(Get-GeurtsHeadingParts -Text $Source)
    foreach ($heading in $headingToId.Keys) {
        if (@($rawParts | Where-Object { $_.Level -eq 2 -and $_.Heading -ceq $heading }).Count -ne 1) { throw "Missing or duplicate controlled heading: $heading" }
    }
    $selected = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::Ordinal)
    foreach ($id in $Sections) {
        if ([string]::IsNullOrWhiteSpace($id) -or ($id -cne 'core' -and -not $idToHeading.ContainsKey($id))) { throw "Unknown controlled section '$id' for $Document." }
        if (-not $selected.Add($id)) { throw "Duplicate requested section '$id'." }
    }
    # Translate original boundaries through audience filtering instead of reparsing
    # concatenated text. Hidden headings still end preceding optional topics.
    $contentLines = [regex]::Matches($Content, '[^\r\n]*(?:\r\n|\n|\r)|[^\r\n]+$')
    if ($contentLines.Count -ne $SourceLines.Count) { throw 'Audience source-line mapping is inconsistent; no partial content returned.' }
    $parts = New-Object 'System.Collections.Generic.List[object]'
    $cursor = 0
    foreach ($rawPart in $rawParts) {
        while ($cursor -lt $SourceLines.Count -and $SourceLines[$cursor] -lt $rawPart.Line) { $cursor++ }
        $start = if ($cursor -lt $contentLines.Count) { $contentLines[$cursor].Index } else { $Content.Length }
        $visible = $cursor -lt $SourceLines.Count -and $SourceLines[$cursor] -eq $rawPart.Line
        [void]$parts.Add([pscustomobject]@{ Heading = $rawPart.Heading; Level = $rawPart.Level; Line = $rawPart.Line; Start = $start; Visible = $visible })
    }
    foreach ($id in $selected) {
        if ($id -ceq 'core') { continue }
        if (@($parts | Where-Object { $_.Level -eq 2 -and $_.Visible -and $_.Heading -ceq $idToHeading[$id] }).Count -ne 1) { throw "Section '$id' is not readable in the chosen audience mode." }
    }
    # Previews need counts only. Full reads can directly reuse the filtered text.
    $copySections = -not $Preview -and $Sections
    $output = if ($copySections) { [System.Text.StringBuilder]::new() }
    $index = New-Object 'System.Collections.Generic.List[object]'
    $skipped = 0
    $firstStart = if ($parts.Count) { $parts[0].Start } else { $Content.Length }
    $readingCharacters = $firstStart
    if ($copySections) { [void]$output.Append($Content, 0, $firstStart) }
    for ($position = 0; $position -lt $parts.Count; $position++) {
        $part = $parts[$position]
        $end = if ($position + 1 -lt $parts.Count) { $parts[$position + 1].Start } else { $Content.Length }
        $length = $end - $part.Start
        $optional = $part.Level -eq 2 -and $headingToId.ContainsKey($part.Heading)
        $id = if ($optional) { $headingToId[$part.Heading] } else { $null }
        $include = -not $Sections -or -not $optional -or $selected.Contains($id)
        if ($part.Level -eq 2 -and $part.Visible) {
            [void]$index.Add([pscustomobject]@{ id = $id; heading = $part.Heading; sourceLine = $part.Line;
                required = -not $optional; selected = $include; characters = $length;
                whenRequired = if ($optional) { $conditions[$id] } else { 'Always in the selected audience mode.' } })
        }
        if ($include) {
            $readingCharacters += $length
            if ($copySections) { [void]$output.Append($Content, $part.Start, $length) }
        }
        elseif ($part.Visible) { $skipped++ }
    }
    [pscustomobject]@{
        Content = if ($Preview) { '' } elseif ($copySections) { $output.ToString() } else { $Content }
        ReadingCharacters = $readingCharacters
        Headings = $index.ToArray()
        SkippedSections = $skipped
    }
}

Export-ModuleMember -Function ConvertTo-GeurtsAudienceText, Read-GeurtsAudienceDocument, Read-GeurtsDocumentationRegistry, Get-GeurtsDocumentationPreviewFailures, Get-GeurtsDocumentationSourceChecks
