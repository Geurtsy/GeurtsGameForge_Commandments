# Version: 1.2.6
[CmdletBinding()]
param(
    [string]$RepositoryRoot,
    [ValidateSet('Text', 'Json')][string]$OutputFormat = 'Text'
)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($RepositoryRoot)) { $RepositoryRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot) }
$gateScript = Join-Path $RepositoryRoot 'Tools/ValidateGeurtsBrickSources.ps1'
. $gateScript -RepositoryRoot $RepositoryRoot -OutputFormat $OutputFormat
$passed = 0
$testFailures = New-Object 'System.Collections.Generic.List[string]'
function Assert-Source([bool]$Condition, [string]$Name) {
    if ($Condition) { $script:passed++ }
    else { $script:testFailures.Add($Name) }
}
function Assert-SourceRejected([scriptblock]$Action, [string]$Name) {
    $rejected = $false
    try { & $Action | Out-Null } catch { $rejected = $true }
    Assert-Source $rejected $Name
}
function New-Comparison {
    return ('{"brick":{"id":"com.geurts.gameforge.example","version":"1.0.0","minimumUnity":"6000.6","dependencies":[{"id":"com.geurts.gameforge.god","minimumVersion":"0.35.0"}]},"package":{"name":"com.geurts.gameforge.example","version":"1.0.0","unity":"6000.6","unityRelease":"3f1","dependencies":{"com.geurts.gameforge.god":"0.35.0","com.unity.modules.audio":"1.0.0"}},"capabilities":{"schemaVersion":"1.0.0","packageId":"com.geurts.gameforge.example","packageVersion":"1.0.0","maturity":"pre_release","features":[],"operations":[],"validation":{"unityVersion":"6000.6.3f1","scope":"Isolated source metadata tests only.","unverified":[]},"prerequisites":[{"id":"com.geurts.gameforge.god","kind":"package","required":true,"minimumVersion":"0.35.0","detail":"Exact required package minimum."}]},"catalogue":{"bricks":[{"id":"com.geurts.gameforge.god","version":"0.35.0","released":true}]}}' | ConvertFrom-Json)
}
function Get-ComparisonIssues($Comparison) {
    return @(Get-GeurtsBrickSourceIssues $Comparison.brick $Comparison.package $Comparison.capabilities $Comparison.catalogue)
}
function Write-SourceFixture([string]$Path, $Value) {
    [System.IO.File]::WriteAllText($Path, ($Value | ConvertTo-Json -Depth 8), (New-Object System.Text.UTF8Encoding($false)))
}
function Invoke-FixtureGate([string[]]$Roots) {
    $output = & $gateScript -RepositoryRoot $fixture -SourceRepositories $Roots -OutputFormat Json
    return [pscustomobject]@{ Code = $LASTEXITCODE; Result = ($output | ConvertFrom-Json) }
}
$temporaryBase = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath())
$fixture = Join-Path $temporaryBase ('ggf-sources-' + [Guid]::NewGuid().ToString('N'))
try {
    foreach ($field in @('maturity','prerequisites','features','operations','validation')) {
        $comparison = New-Comparison
        $comparison.capabilities.PSObject.Properties.Remove($field)
        Assert-Source (@(Get-ComparisonIssues $comparison).Count -gt 0) "Missing capability root $field fails closed"
    }
    foreach ($case in @('duplicate_operation','duplicate_feature','repeated_reference','unknown_reference','planned_operation','invalid_id','invalid_source','missing_description','missing_symbol','non_boolean_consent','missing_implemented','empty_validation')) {
        $comparison = New-Comparison
        $comparison.capabilities.operations = @([pscustomobject]@{ id='inspect_sources'; description='Read-only source rules.'; source='Editor/Provider.cs'; symbol='Provider'; confirmationRequired=$false })
        $comparison.capabilities.features = @([pscustomobject]@{ id='inspection'; description='Read-only owner inspection.'; maturity='pre_release'; provider='editor'; implemented=$true; operations=@('inspect_sources'); validation=@('editor_interface_parity') })
        switch ($case) {
            'duplicate_operation' { $comparison.capabilities.operations += $comparison.capabilities.operations[0] }
            'duplicate_feature' { $comparison.capabilities.features += $comparison.capabilities.features[0] }
            'repeated_reference' { $comparison.capabilities.features[0].operations += 'inspect_sources' }
            'unknown_reference' { $comparison.capabilities.features[0].operations = @('missing_action') }
            'planned_operation' { $comparison.capabilities.features[0].implemented = $false }
            'invalid_id' { $comparison.capabilities.features[0].id = 'Mixed-Case' }
            'invalid_source' { $comparison.capabilities.operations[0].source = '../Provider.cs' }
            'missing_description' { $comparison.capabilities.operations[0].PSObject.Properties.Remove('description') }
            'missing_symbol' { $comparison.capabilities.operations[0].symbol = '' }
            'non_boolean_consent' { $comparison.capabilities.operations[0].confirmationRequired = 'false' }
            'missing_implemented' { $comparison.capabilities.features[0].PSObject.Properties.Remove('implemented') }
            'empty_validation' { $comparison.capabilities.features[0].validation = @() }
        }
        Assert-Source (@(Get-ComparisonIssues $comparison).Count -gt 0) "Invalid capability $case fails closed"
    }
    $comparison = New-Comparison
    Assert-Source (@(Get-ComparisonIssues $comparison).Count -eq 0) 'Matching manifests pass; non-Forge Unity dependencies need no brick catalogue entries'
    foreach ($supported in @('6000.6:3f1', '6000.6:3p1', '6000.6:10f1', '6000.10:0f1')) {
        $comparison = New-Comparison
        $series, $release = $supported.Split(':')
        $comparison.package.unity = $comparison.brick.minimumUnity = $series
        $comparison.package.unityRelease = $release
        Assert-Source (@(Get-ComparisonIssues $comparison).Count -eq 0) "Declared Unity minimum $series.$release is eligible"
    }
    foreach ($unsupported in @('6000.5:20f1', '6000.6:2f12', '6000.6:3a9', '6000.6:3b99', '6000.6:3c2', '6000.6:3f0')) {
        $comparison = New-Comparison
        $series, $release = $unsupported.Split(':')
        $comparison.package.unity = $comparison.brick.minimumUnity = $series
        $comparison.package.unityRelease = $release
        Assert-Source ((Get-ComparisonIssues $comparison) -match 'below the shared floor') "Below-floor Unity minimum $series.$release is rejected"
    }
    foreach ($invalidRelease in @($null, '', '6000.6.3f1', '3x2', '3f99999999999', 3)) {
        $comparison = New-Comparison
        $comparison.package.unityRelease = $invalidRelease
        Assert-Source ((Get-ComparisonIssues $comparison) -match 'must declare a valid Unity minimum') "Invalid unityRelease '$invalidRelease' is rejected"
    }
    $comparison = New-Comparison
    $comparison.package.PSObject.Properties.Remove('unity')
    Assert-Source ((Get-ComparisonIssues $comparison) -match 'must declare a valid Unity minimum') 'Missing unity property is rejected'
    $comparison = New-Comparison
    $comparison.brick.minimumUnity = '6000.7'
    Assert-Source ((Get-ComparisonIssues $comparison) -match 'minimumUnity.*must match') 'Catalogue Unity series must agree with the pinned package'
    foreach ($minimum in @('0.33.1', '0.34.0', '0.36.0')) {
        $comparison = New-Comparison
        $comparison.brick.dependencies[0].minimumVersion = $minimum
        Assert-Source ((Get-ComparisonIssues $comparison) -match 'catalogue minimum') "Understated or overstated catalogue minimum $minimum is rejected"
    }
    $comparison = New-Comparison
    $comparison.brick.dependencies = @()
    Assert-Source (@(Get-ComparisonIssues $comparison).Count -gt 0) 'Omitted required catalogue dependency is rejected'
    $comparison = New-Comparison
    $comparison.package.dependencies.PSObject.Properties.Remove('com.geurts.gameforge.god')
    Assert-Source (@(Get-ComparisonIssues $comparison).Count -gt 0) 'Extra catalogue or capability dependency cannot invent a package requirement'
    $comparison = New-Comparison
    $comparison.brick.dependencies += $comparison.brick.dependencies[0]
    Assert-Source ((Get-ComparisonIssues $comparison) -match 'Duplicate catalogue dependency') 'Duplicate catalogue dependencies are rejected'
    foreach ($mutation in @('minimum', 'missing', 'optional', 'duplicate')) {
        $comparison = New-Comparison
        switch ($mutation) {
            'minimum' { $comparison.capabilities.prerequisites[0].minimumVersion = '0.34.0' }
            'missing' { $comparison.capabilities.prerequisites = @() }
            'optional' { $comparison.capabilities.prerequisites[0].required = $false }
            'duplicate' { $comparison.capabilities.prerequisites += $comparison.capabilities.prerequisites[0] }
        }
        Assert-Source (@(Get-ComparisonIssues $comparison).Count -gt 0) "Capability prerequisite $mutation mismatch is rejected"
    }
    foreach ($mutation in @('old', 'unreleased', 'missing')) {
        $comparison = New-Comparison
        switch ($mutation) {
            'old' { $comparison.catalogue.bricks[0].version = '0.34.0' }
            'unreleased' { $comparison.catalogue.bricks[0].released = $false }
            'missing' { $comparison.catalogue.bricks = @() }
        }
        Assert-Source (@(Get-ComparisonIssues $comparison).Count -gt 0) "Required provider $mutation state cannot satisfy a release"
    }
    foreach ($mutation in @('package_id', 'package_version', 'capability_id', 'capability_version', 'schema')) {
        $comparison = New-Comparison
        switch ($mutation) {
            'package_id' { $comparison.package.name = 'com.geurts.gameforge.wrong' }
            'package_version' { $comparison.package.version = '0.9.0' }
            'capability_id' { $comparison.capabilities.packageId = 'com.geurts.gameforge.wrong' }
            'capability_version' { $comparison.capabilities.packageVersion = '0.9.0' }
            'schema' { $comparison.capabilities.schemaVersion = '2.0.0' }
        }
        Assert-Source (@(Get-ComparisonIssues $comparison).Count -gt 0) "Release $mutation mismatch is rejected"
    }
    $comparison = New-Comparison
    $comparison.brick.dependencies = @()
    $comparison.package.dependencies = @{}
    $comparison.capabilities.prerequisites = @()
    Assert-Source (@(Get-ComparisonIssues $comparison).Count -eq 0) 'Independent installer and passive adapter need no God dependency'
    $comparison = New-Comparison
    $comparison.capabilities.prerequisites += [pscustomobject]@{ id = 'com.geurts.gameforge.optional'; kind = 'package'; required = $false; minimumVersion = '9.0.0'; detail='Optional peer only.' }
    Assert-Source (@(Get-ComparisonIssues $comparison).Count -eq 0) 'Optional peer capabilities do not become required dependencies'

    Assert-Source ((Get-GeurtsRepositoryIdentity 'git@github.com:Geurtsy/Example.git') -ceq 'geurtsy/example') 'SSH checkout origins match HTTPS catalogue repositories'
    $pin = Get-GeurtsPinnedSource 'https://github.com/Geurtsy/Example.git?path=Packages~/Peer#v1.0.0'
    Assert-Source ($pin.Repository -ceq 'geurtsy/example' -and $pin.Prefix -ceq 'Packages~/Peer/' -and $pin.Ref -ceq 'v1.0.0') 'Immutable release tags and safe subpackage paths are resolved'
    foreach ($source in @(
        'https://github.com/Geurtsy/Example.git#main',
        'https://github.com/Geurtsy/Example.git#1234567',
        'https://github.com/Geurtsy/Example.git?path=../Peer#v1.0.0',
        'https://github.com/Geurtsy/Example.git?path=%2e%2e/Peer#v1.0.0',
        'https://github.com/Geurtsy/Example.git?path=/Peer#v1.0.0',
        'https://github.com/Geurtsy/Example.git?path=Peer\Other#v1.0.0'
    )) { Assert-SourceRejected { Get-GeurtsPinnedSource $source } "Mutable, ambiguous or unsafe source is rejected: $source" }

    # End-to-end fixtures are disposable Git sources, never a consumer or Unity project.
    $deepestFixturePath = Join-Path $fixture 'peer/Packages~/Peer/ForgeCapabilities.json'
    if ($deepestFixturePath.Length -ge 260) { throw "Fixture path is $($deepestFixturePath.Length) characters: $deepestFixturePath" }
    New-Item -ItemType Directory -Path (Join-Path $fixture 'GeurtsTechniques') -Force | Out-Null
    $sourceRoots = @()
    $entries = @()
    foreach ($owner in @('god', 'peer')) {
        $root = Join-Path $fixture $owner
        $prefix = if ($owner -eq 'peer') { 'Packages~/Peer/' } else { '' }
        $packageRoot = Join-Path $root $prefix
        New-Item -ItemType Directory -Path $packageRoot -Force | Out-Null
        $sample = New-Comparison
        if ($owner -eq 'god') {
            $sample.brick.id = 'com.geurts.gameforge.god'; $sample.brick.version = '0.35.0'; $sample.brick.dependencies = @()
            $sample.package.name = $sample.brick.id; $sample.package.version = $sample.brick.version; $sample.package.dependencies = @{}
            $sample.capabilities.packageId = $sample.brick.id; $sample.capabilities.packageVersion = $sample.brick.version; $sample.capabilities.prerequisites = @()
            $sample.capabilities.operations = @(
                [pscustomobject]@{ id='inspect_sources'; description='Read-only fixture source rules.'; source='Editor/Provider.cs'; symbol='FixtureProvider'; confirmationRequired=$false }
                [pscustomobject]@{ id='inspect_validation'; description='Read fixture validation results.'; source='Editor/Provider.cs'; symbol='EditorValidationProvider'; confirmationRequired=$false }
            )
            New-Item -ItemType Directory -Path (Join-Path $packageRoot 'Editor') -Force | Out-Null
            [System.IO.File]::WriteAllText((Join-Path $packageRoot 'Editor/Provider.cs'), 'internal static class FixtureProvider {} internal static class EditorValidationProvider {}')
        }
        Write-SourceFixture (Join-Path $packageRoot 'package.json') $sample.package
        Write-SourceFixture (Join-Path $packageRoot 'ForgeCapabilities.json') $sample.capabilities
        [IO.Directory]::CreateDirectory((Join-Path $packageRoot 'Content.tmp')) | Out-Null
        [IO.File]::WriteAllText((Join-Path $packageRoot 'Content.tmp/file with space.asset'), 'Imported directory ending in .tmp is not a temporary file.')
        [IO.File]::WriteAllText((Join-Path $packageRoot 'Content.tmp.meta'), ("fileFormatVersion: 2`nguid: " + [Guid]::NewGuid().ToString('N') + "`nfolderAsset: yes`n"))
        # Synthetic metadata is fixture input only, never a shipped Unity asset.
        [IO.File]::WriteAllText((Join-Path $packageRoot 'AGENTS.md'), 'Fixture instructions.')
        foreach ($file in @(Get-ChildItem -LiteralPath $packageRoot -File -Recurse | Where-Object { $_.Extension -ne '.meta' })) {
            [IO.File]::WriteAllText(($file.FullName + '.meta'), ("fileFormatVersion: 2`nguid: " + [Guid]::NewGuid().ToString('N') + "`n"))
        }
        if ($owner -eq 'god') {
            [IO.File]::WriteAllText((Join-Path $packageRoot 'Editor.meta'), ("fileFormatVersion: 2`nguid: " + [Guid]::NewGuid().ToString('N') + "`nfolderAsset: yes`n"))
            # Unity exclusions must not hide a missing metadata error on their normal parent.
            foreach ($ignored in @('Documentation~/Guide.md', '.github/workflows/release.yml', 'cvs/private.txt', 'Cache~/skip.asset', 'notes.tmp', 'notes.tmp.meta', 'backup~', 'backup~.meta', '.hidden')) {
                $ignoredPath = Join-Path $packageRoot $ignored
                [IO.Directory]::CreateDirectory((Split-Path -Parent $ignoredPath)) | Out-Null
                [IO.File]::WriteAllText($ignoredPath, 'Ignored fixture content.')
            }
            [IO.File]::WriteAllText((Join-Path $packageRoot 'Empty.meta'), ("fileFormatVersion: 2`nguid: " + [Guid]::NewGuid().ToString('N') + "`nfolderAsset: yes`n"))
        }
        Invoke-GeurtsGitRead $root @('init', '-q', '-b', 'main') | Out-Null
        Invoke-GeurtsGitRead $root @('remote', 'add', 'origin', "https://github.com/fixture/$owner.git") | Out-Null
        # Git's custom display settings and binary path attributes must not change declaration framing.
        foreach ($setting in @('grep.lineNumber','grep.column','grep.heading','grep.break')) {
            Invoke-GeurtsGitRead $root @('config', '--local', $setting, 'true') | Out-Null
        }
        [IO.File]::WriteAllText((Join-Path $root '.gitattributes'), "package.json -diff`nForgeCapabilities.json -diff`n")
        Invoke-GeurtsGitRead $root @('add', '--', '.') | Out-Null
        Invoke-GeurtsGitRead $root @('-c', 'user.name=Forge Tests', '-c', 'user.email=tests@example.invalid', 'commit', '-qm', 'Fixture') | Out-Null
        $commit = Invoke-GeurtsGitRead $root @('rev-parse', 'HEAD')
        $source = "https://github.com/fixture/$owner.git" + $(if ($prefix) { '?path=' + $prefix.TrimEnd('/') } else { '' }) + '#' + $commit
        $sample.brick | Add-Member released $true
        $sample.brick | Add-Member sourceKind 'git'
        $sample.brick | Add-Member source $source
        $entries += $sample.brick
        $sourceRoots += $root
    }
    $fixtureCatalogue = [pscustomobject]@{ schemaVersion = 1; packageVersion = '1.0.0'; bricks = $entries }
    $fixtureCataloguePath = Join-Path $fixture 'GeurtsTechniques/GeurtsBrickCatalogue.json'
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
    $workingPackage = Join-Path $fixture 'peer/Packages~/Peer/package.json'
    [System.IO.File]::WriteAllText($workingPackage, 'Uncommitted content must not be read or overwritten.')
    $workingHash = (Get-FileHash -LiteralPath $workingPackage).Hash
    [System.IO.File]::WriteAllText((Join-Path $fixture 'god/Editor/Provider.cs'), 'Uncommitted source without the claimed provider must not be read.')
    $check = Invoke-FixtureGate $sourceRoots
    Assert-Source ($check.Code -eq 0 -and $check.Result.status -ceq 'VALID' -and $check.Result.checks.Count -eq 2) 'CLI validates exact pinned commits including a nested package'
    Assert-Source ($check.Result.checks[0].id -ceq $entries[0].id -and $check.Result.checks[1].id -ceq $entries[1].id) 'Concurrent checks report in catalogue order'
    Assert-Source ((Get-FileHash -LiteralPath $workingPackage).Hash -ceq $workingHash) 'CLI preserves uncommitted checkout files'
    $nestedRoot = $sourceRoots[1]
    $goodNestedSource = $entries[1].source
    $goodNestedCommit = $goodNestedSource.Split('#')[1]
    $nestedManifest = 'Packages~/Peer/package.json'
    $sample = Invoke-GeurtsGitRead $nestedRoot @('show', ($goodNestedCommit + ':' + $nestedManifest)) | ConvertFrom-Json
    $sample.unityRelease = '3b99'
    Write-SourceFixture $workingPackage $sample
    Invoke-GeurtsGitRead $nestedRoot @('add', '--', $nestedManifest) | Out-Null
    Invoke-GeurtsGitRead $nestedRoot @('-c','user.name=Forge Tests','-c','user.email=tests@example.invalid','commit','-qm','Below-floor Unity package') | Out-Null
    $badNestedCommit = Invoke-GeurtsGitRead $nestedRoot @('rev-parse', 'HEAD')
    $entries[1].source = $goodNestedSource -replace '#[a-f0-9]{40}$', ('#' + $badNestedCommit)
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
    $sample.unityRelease = '3f1'
    Write-SourceFixture $workingPackage $sample
    $check = Invoke-FixtureGate $sourceRoots
    Assert-Source ($check.Code -ne 0 -and [bool]($check.Result.failures -match '6000\.6\.3b99.*below the shared floor')) 'A valid worktree cannot mask a below-floor pinned package'
    Assert-Source ($check.Result.checks.Count -eq 2 -and $check.Result.checks[0].passed -eq $true -and
        $check.Result.checks[1].passed -eq $false -and $check.Result.checks[1].id -ceq $entries[1].id) 'An invalid owner retains its finding beside an independent valid owner'
    Invoke-GeurtsGitRead $nestedRoot @('reset', '--hard', $goodNestedCommit) | Out-Null
    $entries[1].source = $goodNestedSource
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue

    # Missing committed metadata is the original immutable-package regression.
    # Cheap static inspection cannot prove the gate rejects it; exercise real Git commits.
    $metadataRoot = $sourceRoots[0]
    $goodCommit = Invoke-GeurtsGitRead $metadataRoot @('rev-parse', 'HEAD')
    foreach ($case in @('missing_instruction', 'missing_folder', 'malformed_guid', 'duplicate_guid', 'repeated_guid_key', 'wrong_folder', 'repeated_folder_key', 'orphan_file', 'streaming_dot')) {
        Invoke-GeurtsGitRead $metadataRoot @('reset', '--hard', $goodCommit) | Out-Null
        $instructionMeta = Join-Path $metadataRoot 'AGENTS.md.meta'
        switch ($case) {
            'missing_instruction' { Invoke-GeurtsGitRead $metadataRoot @('rm', '-q', '--', 'AGENTS.md.meta') | Out-Null }
            'missing_folder' { Invoke-GeurtsGitRead $metadataRoot @('rm', '-q', '--', 'Editor.meta') | Out-Null }
            'malformed_guid' { [IO.File]::WriteAllText($instructionMeta, "fileFormatVersion: 2`nguid: invalid`n") }
            'duplicate_guid' { [IO.File]::WriteAllText($instructionMeta, [IO.File]::ReadAllText((Join-Path $metadataRoot 'package.json.meta'))) }
            'repeated_guid_key' {
                $validMeta = [IO.File]::ReadAllText($instructionMeta)
                $guidLine = [regex]::Match($validMeta, '(?m)^guid: [a-fA-F0-9]{32}').Value
                [IO.File]::AppendAllText($instructionMeta, "`n$guidLine`n")
            }
            'wrong_folder' { [IO.File]::WriteAllText((Join-Path $metadataRoot 'Editor.meta'), [IO.File]::ReadAllText($instructionMeta)) }
            'repeated_folder_key' { [IO.File]::AppendAllText((Join-Path $metadataRoot 'Editor.meta'), "`nfolderAsset: yes`n") }
            'orphan_file' { [IO.File]::WriteAllText((Join-Path $metadataRoot 'Orphan.txt.meta'), [IO.File]::ReadAllText($instructionMeta).Replace('guid: ', 'guid: 0')) }
            'streaming_dot' {
                [IO.Directory]::CreateDirectory((Join-Path $metadataRoot 'StreamingAssets')) | Out-Null
                [IO.File]::WriteAllText((Join-Path $metadataRoot 'StreamingAssets/.config'), 'Imported dot file must not be excluded.')
            }
        }
        Invoke-GeurtsGitRead $metadataRoot @('add', '--', '.') | Out-Null
        Invoke-GeurtsGitRead $metadataRoot @('-c','user.name=Forge Tests','-c','user.email=tests@example.invalid','commit','-qm',"Metadata $case") | Out-Null
        $badCommit = Invoke-GeurtsGitRead $metadataRoot @('rev-parse', 'HEAD')
        # Restoring only working-tree metadata cannot repair an immutable committed tree.
        if ($case -eq 'missing_instruction') { Invoke-GeurtsGitRead $metadataRoot @('restore', ('--source=' + $goodCommit), '--', 'AGENTS.md.meta') | Out-Null }
        $issues = @(Get-GeurtsMetadataIssues $metadataRoot $badCommit)
        $expected = switch ($case) {
            'missing_instruction' { 'Missing committed Unity metadata: AGENTS.md.meta' }
            'missing_folder' { 'Missing committed Unity metadata: Editor.meta' }
            'malformed_guid' { 'Invalid Unity metadata GUID: AGENTS.md.meta' }
            'duplicate_guid' { 'Duplicate Unity metadata GUID:' }
            'repeated_guid_key' { 'Invalid Unity metadata GUID: AGENTS.md.meta' }
            'wrong_folder' { 'folder marker disagrees' }
            'repeated_folder_key' { 'Unity metadata folder marker disagrees with asset: Editor.meta' }
            'orphan_file' { 'Orphan Unity file metadata: Orphan.txt.meta' }
            'streaming_dot' { 'Missing committed Unity metadata: StreamingAssets/.config.meta' }
        }
        Assert-Source ([bool]($issues -match [regex]::Escape($expected))) "Committed metadata $case fails with an actionable path"
        if ($case -eq 'missing_instruction') {
            $output = & $gateScript -MetadataRepository $metadataRoot -MetadataRef $badCommit -OutputFormat Json
            $metadataCode = $LASTEXITCODE
            $metadataResult = $output | ConvertFrom-Json
            Assert-Source ($metadataCode -ne 0 -and $metadataResult.status -ceq 'INVALID') 'New-brick standalone release gate rejects missing committed sidecar'
            $entries[0].source = $entries[0].source -replace '#[a-f0-9]{40}$', ('#' + $badCommit)
            Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
            $check = Invoke-FixtureGate $sourceRoots
            Assert-Source ($check.Code -ne 0 -and [bool]($check.Result.failures -match 'AGENTS.md.meta')) 'Catalogue source publication gate rejects missing metadata automatically'
            $entries[0].source = $entries[0].source -replace '#[a-f0-9]{40}$', ('#' + $goodCommit)
            Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
        }
        # Clean task-owned disposable additions before the next fixture case.
        foreach ($extra in @('Orphan.txt.meta', 'StreamingAssets')) {
            $extraPath = [IO.Path]::GetFullPath((Join-Path $metadataRoot $extra))
            if (-not $extraPath.StartsWith([IO.Path]::GetFullPath($fixture).TrimEnd('\','/') + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw "Unsafe fixture cleanup: $extraPath" }
            if (Test-Path -LiteralPath $extraPath) { Remove-Item -LiteralPath $extraPath -Recurse -Force }
        }
    }
    Invoke-GeurtsGitRead $metadataRoot @('reset', '--hard', $goodCommit) | Out-Null
    $output = & $gateScript -MetadataRepository $sourceRoots[1] -MetadataRef HEAD -MetadataPackagePath 'Packages~/Peer' -OutputFormat Json
    $metadataCode = $LASTEXITCODE
    $metadataResult = $output | ConvertFrom-Json
    Assert-Source ($metadataCode -eq 0 -and $metadataResult.checks[0].commit -ceq ($entries[1].source.Split('#')[1])) 'Standalone gate checks nested package contents, not its ignored repository parent'
    Invoke-GeurtsGitRead $metadataRoot @('rm', '-q', '--', 'ForgeCapabilities.json') | Out-Null
    Invoke-GeurtsGitRead $metadataRoot @('-c','user.name=Forge Tests','-c','user.email=tests@example.invalid','commit','-qm','Missing capability declaration') | Out-Null
    $missingCapabilityCommit = Invoke-GeurtsGitRead $metadataRoot @('rev-parse', 'HEAD')
    $entries[0].source = $entries[0].source -replace '#[a-f0-9]{40}$', ('#' + $missingCapabilityCommit)
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
    $check = Invoke-FixtureGate $sourceRoots
    Assert-Source ($check.Code -ne 0 -and [bool]($check.Result.failures -match 'Missing or empty committed ForgeCapabilities.json')) 'Batched declaration read requires both exact committed files'
    Invoke-GeurtsGitRead $metadataRoot @('reset', '--hard', $goodCommit) | Out-Null
    $entries[0].source = $entries[0].source -replace '#[a-f0-9]{40}$', ('#' + $goodCommit)
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue

    Invoke-GeurtsGitRead $metadataRoot @('rm', '-q', '--', 'package.json') | Out-Null
    $manifestDirectory = Join-Path $metadataRoot 'package.json'
    [IO.Directory]::CreateDirectory($manifestDirectory) | Out-Null
    [IO.File]::WriteAllText((Join-Path $manifestDirectory 'notes.tmp'), 'Nonempty Git tree with no imported child.')
    [IO.File]::AppendAllText(($manifestDirectory + '.meta'), "folderAsset: yes`n")
    Invoke-GeurtsGitRead $metadataRoot @('add', '--', 'package.json', 'package.json.meta') | Out-Null
    Invoke-GeurtsGitRead $metadataRoot @('-c','user.name=Forge Tests','-c','user.email=tests@example.invalid','commit','-qm','Manifest path is a directory') | Out-Null
    $badManifestCommit = Invoke-GeurtsGitRead $metadataRoot @('rev-parse', 'HEAD')
    $output = & $gateScript -MetadataRepository $metadataRoot -MetadataRef $badManifestCommit -OutputFormat Json
    $metadataCode = $LASTEXITCODE
    $metadataResult = $output | ConvertFrom-Json
    Assert-Source ($metadataCode -ne 0 -and [bool]($metadataResult.failures -match 'no committed regular package.json file')) 'Standalone gate refuses a directory in place of the package manifest'
    Invoke-GeurtsGitRead $metadataRoot @('reset', '--hard', $goodCommit) | Out-Null

    [IO.File]::WriteAllText((Join-Path $metadataRoot 'Editor/Provider.cs'), 'internal static class FixtureProvider {}')
    $beforeSource = $entries[0].source
    $root = $sourceRoots[0]
    Invoke-GeurtsGitRead $root @('add', '--', 'Editor/Provider.cs') | Out-Null
    Invoke-GeurtsGitRead $root @('-c','user.name=Forge Tests','-c','user.email=tests@example.invalid','commit','-qm','Missing declared symbol') | Out-Null
    $entries[0].source = $beforeSource -replace '#[a-f0-9]{40}$', ('#' + (Invoke-GeurtsGitRead $root @('rev-parse','HEAD')))
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
    Invoke-GeurtsGitRead $root @('restore', ('--source=' + $beforeSource.Split('#')[1]), '--', 'Editor/Provider.cs') | Out-Null
    $check = Invoke-FixtureGate $sourceRoots
    Assert-Source ($check.Code -ne 0 -and [bool]($check.Result.failures -match 'symbol is absent.*inspect_validation')) 'Each operation checks its own pinned symbol when two operations share one source file'
    $entries[0].source = $beforeSource
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
    $check = Invoke-FixtureGate @($sourceRoots[0])
    Assert-Source ($check.Code -ne 0 -and ($check.Result.failures -match 'Missing owning source checkout')) 'Missing owning checkout fails closed'
    $entries[1].dependencies[0].minimumVersion = '0.34.0'
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
    $check = Invoke-FixtureGate $sourceRoots
    Assert-Source ($check.Code -ne 0 -and ($check.Result.failures -match 'catalogue minimum')) 'CLI rejects the original God minimum regression'
    $entries[1].dependencies[0].minimumVersion = '0.35.0'
    $entries[1].source = $entries[1].source -replace '#[a-f0-9]{40}$', ('#' + ('0' * 40))
    Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
    $check = Invoke-FixtureGate $sourceRoots
    Assert-Source ($check.Code -ne 0 -and ($check.Result.failures -match 'Git read failed')) 'Missing pinned commit cannot fall back to HEAD'
    $check = Invoke-FixtureGate @()
    Assert-Source ($check.Code -ne 0 -and ($check.Result.failures -match 'SourceRepositories is required')) 'Publication cannot pass without source evidence'

    # Reuse the disposable nested owner and exercise the catalogue CLI at real commits.
    $multiplayer = New-Comparison
    $multiplayer.brick.id = $multiplayer.package.name = $multiplayer.capabilities.packageId = 'com.geurts.gameforge.multiplayer'
    $multiplayer.brick.version = $multiplayer.package.version = $multiplayer.capabilities.packageVersion = '0.6.6'
    Write-SourceFixture $workingPackage $multiplayer.package
    Write-SourceFixture (Join-Path $nestedRoot 'Packages~/Peer/ForgeCapabilities.json') $multiplayer.capabilities
    $declarationPath = Join-Path $nestedRoot 'Packages~/Peer/MultiplayerDependencies.json'
    $entries[1].id = $multiplayer.brick.id
    $entries[1].version = $multiplayer.brick.version
    foreach ($case in @('missing', 'invalid_json', 'stale', 'matching')) {
        if ($case -ne 'missing') {
            $content = switch ($case) {
                'invalid_json' { '[{"packageVersion":"0.6.6"}]' }
                'stale' { '{"packageVersion":"0.6.2"}' }
                'matching' { '{"packageVersion":"0.6.6"}' }
            }
            [IO.File]::WriteAllText($declarationPath, $content)
            if ($case -eq 'invalid_json') {
                [IO.File]::WriteAllLines(($declarationPath + '.meta'), @('fileFormatVersion: 2', ('guid: ' + [Guid]::NewGuid().ToString('N'))))
            }
        }
        Invoke-GeurtsGitRead $nestedRoot @('add', '--', 'Packages~/Peer') | Out-Null
        Invoke-GeurtsGitRead $nestedRoot @('-c','user.name=Forge Tests','-c','user.email=tests@example.invalid','commit','-qm',"Multiplayer declaration $case") | Out-Null
        $pinned = Invoke-GeurtsGitRead $nestedRoot @('rev-parse', 'HEAD')
        $entries[1].source = $goodNestedSource -replace '#[a-f0-9]{40}$', ('#' + $pinned)
        Write-SourceFixture $fixtureCataloguePath $fixtureCatalogue
        if ($case -eq 'stale') { [IO.File]::WriteAllText($declarationPath, '{"packageVersion":"0.6.6"}') }
        if ($case -eq 'matching') { [IO.File]::WriteAllText($declarationPath, '{"packageVersion":"0.6.2"}') }
        $check = Invoke-FixtureGate $sourceRoots
        $selected = @($check.Result.checks | Where-Object id -ceq $entries[1].id)
        switch ($case) {
            'matching' {
                Assert-Source ($check.Code -eq 0 -and $selected.Count -eq 1 -and $selected[0].passed -and $selected[0].commit -ceq $pinned) 'Matching nested Multiplayer declaration passes despite stale checkout bytes'
            }
            'stale' {
                Assert-Source ($check.Code -ne 0 -and $selected.Count -eq 1 -and $selected[0].commit -ceq $pinned -and
                    [bool]($selected[0].issues -match 'packageVersion must match selected Multiplayer release')) 'Stale pinned Multiplayer declaration fails despite corrected checkout bytes'
            }
            default {
                Assert-Source ($check.Code -ne 0 -and $selected.Count -eq 1 -and
                    [bool]($selected[0].issues -match 'requires a readable JSON object in MultiplayerDependencies.json')) "Multiplayer declaration $case fails at its pinned commit"
            }
        }
    }
}
catch { $testFailures.Add("Harness error: $($_.Exception.Message) at line $($_.InvocationInfo.ScriptLineNumber)") }
finally {
    if (Test-Path -LiteralPath $fixture) {
        $fullFixture = [System.IO.Path]::GetFullPath($fixture)
        if (-not $fullFixture.StartsWith($temporaryBase, [System.StringComparison]::OrdinalIgnoreCase) -or
            (Split-Path -Leaf $fullFixture) -notmatch '^ggf-sources-[a-f0-9]{32}$') { throw "Unsafe cleanup path: $fullFixture" }
        Remove-Item -LiteralPath $fullFixture -Recurse -Force
    }
}
$testResult = [pscustomobject]@{ status = $(if ($testFailures.Count) { 'FAILED' } else { 'PASSED' }); passed = $passed; failed = $testFailures.Count; failures = $testFailures.ToArray() }
if ($OutputFormat -eq 'Json') { $testResult | ConvertTo-Json -Depth 5 }
else { Write-Host ("Source tests: passed={0}, failed={1}" -f $passed, $testFailures.Count); $testFailures | ForEach-Object { Write-Host $_ -ForegroundColor Red } }
if ($testFailures.Count) { exit 1 }
exit 0
