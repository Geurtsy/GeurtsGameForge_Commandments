<!-- GEURTS-AUDIENCE: AI-READ -->
# Geurts Commandments Service and Companion Compatibility Technique

**Version:** 4.0.2
**Contract schema:** 4.0.0
**Status:** Draft normative technique
**Audience:** AI agents only
**Required package path:** `GeurtsTechniques/GeurtsCommandmentsCompanionTechnique.md`

## 1. Scope and Ownership

God **0.29.0 or newer** owns Commandments viewing, acquisition, explicit version checks, confirmed updates and shared status in its existing Editor assembly. `AGENTS.md` remains the sole resolver for package-file selection, versions, subject ownership, applicability, reading order and conflicts. The retained technique/contract filenames and the word companion in the schema lifecycle below are compatibility vocabulary for this God-owned service, not permission for another updater.

God is a Windows-only, Editor-service owner installed through Unity Package Manager from `Geurtsy/com.geurts.gameforge.god`. It requires separately installed licensed Odin Inspector and Quantum Console assemblies. The passive compatibility adapter in `Geurtsy/com.geurts.gameforge.commandments` has no God or other Unity Package Manager package dependency, no vendor references, no lifecycle callbacks, no network transport and no menu or console-command registrations. It cannot acquire content without the supported God service.

`Geurtsy/GeurtsGameForge_Commandments` remains the sole source and authority for generic Geurts Game Forge documentation. This repository contains no Commandments Companion plugin code or God implementation. Ordinary Markdown tools can read local Commandments without any Unity package. AGENTS.md's **StandardsOnly** profile and [Standards-Only Technique](GeurtsStandardsOnlyTechnique.md) also permit applying the documentation as development standards without Forge packages. Manual official source checkout/snapshot acquisition is outside this God-owned service lifecycle; it grants no managed-target replacement or agent-route authority and does not create a second updater. Content releases do not require a God release while God supports the selected schema 4.0.0 contract and the pinned setup payloads. God must not bundle a generic Commandments copy in `Documentation~/`.

The God-owned service uses no external installer, Windows bootstrap or batch-driven setup. The optional standalone routes below are separate from God and BigBang. BigBang may install prerequisites and God, then offer this God-owned update through the public API after verified compilation. The God service owns the confirmation and acquisition; BigBang adds no content engine or mutation target.

### Public Editor interfaces and no-code use

Open **Tools > Geurts Game Forge > Commandments** or **View Commandments** inside God. The view includes installed and available content versions, explicit check/update actions, shared progress/failure, module preference and an offline local reader. Package versions and content versions remain separate. Opening, restoring, resizing or scrolling a view does not check remotely or acquire content.

`Geurts.GameForge.God.Editor.CommandmentsIntegration` (API 1.2.0, assembly `Geurts.GameForge.God.Editor`) is the supported Editor interface for status/version/progress, Changed events, explicit checking, confirmed manual updates, host operation guards, local reading and owned embedded views. `CommandmentsSetupIntegration` retains compatibility forwarding to the installed Angels owner for guide and Git Ignore helpers. Missing Angels produces an actionable owner explanation. Local foundation inspection and bounded exact-byte reads remain on God and work independently of module/update preferences; setup-contract compatibility is separate from remote comparison. Install Codex guide remains a user-selected, independently confirmed action owned by the AGENTS.md Technique; it writes only the selected guide.

Angels and custom Editor callers use these public interfaces and the same controller; no runtime assembly may reference them. BigBang must remain compile-independent: its normal handoff executes God's existing menu only after verified installation. A future optional integration can discover the public Editor API after God is present; it must not add runtime documentation dependencies or silently acquire content. This contract authorizes no Angels implementation.

CreateEmbeddedWindow(Action<string>) returns an unshown, independent view. The host owns its lifetime, destroys it on Back/closure, and never reuses or closes a user's standalone window. Its complete version/check/update controls remain visible in God; its callback is navigation only. Explicit content actions use the same confirmation, guards and status. Local reading accepts only a bounded file beneath GeurtsGameForgeCommandments, rejects traversal/reparse escapes, and never selects game design files.

The compact God card and standalone/embedded view show received archive bytes and a progress bar. Use a measured percentage only when the response supplies a positive total; otherwise show activity and received size until EOF establishes the exact archive size. Keep the last byte snapshot visible through extraction, validation and the final outcome, with each later stage reported separately. Transfer completion never certifies update success or local integrity. The read-only DownloadProgress snapshot (API 1.2) exposes ReceivedBytes, nullable TotalBytes/Fraction, Complete and SizeLabel. This measures compressed archive bytes, not installed documentation size. It starts no work and adds no HEAD/range probe, second archive request, project file or consent. This prohibition applies to the DownloadProgress observer; the separate user-invoked Check may use only the bounded header-only size probe defined below.

### Documentation identity and pre-download size

**Implementation status:** God 0.48.11 implements the candidate identity display and explicit size check. The Windows Unity 6000.6.10f1 acceptance verified exact-source metadata, conditional source-size fallback, and the separate confirmed Update. See the [metadata evidence](https://github.com/Geurtsy/com.geurts.gameforge.god/blob/80658c5099f7b2201e1171a51cabdbdf95785332/Documentation~/Validation/CommandmentsDownloadMetadata.json). This guidance does not add a public God API, schema field or snapshot receipt. The [AI entry](../AGENTS.md#documentation-identity-and-freshness) owns documentation identity/freshness interpretation. Apply this display contract in God's card, standalone/embedded content views and other existing surfaces that offer this documentation download; installer/handoff surfaces reuse the owning content service and do not become a second updater.

Before archive acquisition, show the authoritative documentation repository, checked candidate revision and its AGENTS.md package version when verified, separately from the installed local snapshot and game/brick versions. Label publication as Released, Pending or Unknown from matching evidence. Cached values retain their source and observation time; unknown freshness is not Latest. A changed candidate invalidates its previous version and size display. Do not inspect managed targets during remote metadata checks or turn comparison-only last-successful-install state into an integrity receipt.

Present two separate quantities: compressed transfer size for the actual archive bytes, and estimated installed/extracted disk size. Bind every available size and version to the exact documentation candidate revision and archive identity. Label each value Exact, Estimated or Unknown according to its evidence; an installed estimate must explain that extracted logical file bytes can differ from allocated disk space and exclude temporary/staging headroom unless explicitly included. Unknown size remains a usable state and does not require a new approval step. An exact asset length applies only to that same asset; do not reuse it for a differently generated commit archive. GitHub repository disk size is not a documentation download estimate. Received-byte progress is not a pre-download estimate.

Only a user-invoked Check may issue one bounded header-only request for the exact candidate archive. This is the narrow size-probe exception; apply the existing official-source and redirect validation, finite timeout and cancellation. Accept only a trustworthy positive Content-Length for that same revision and archive identity, recording its observation time and labelling it as a compressed download estimate. Absent, zero, invalid, stale, mismatched or unsupported length displays Download size unavailable. Never fall back to a range request, archive-body download or retry loop to discover size. A header length supplies no installed/extracted-size estimate. Keep ordinary AI/Unity startup, restored views and option toggles offline; previously opted-in opening checks gain no new size request. Confirmed Update and transfer observers do not add a size probe. Never download an archive merely to calculate its size. Already available matching evidence may be shown without a request; missing evidence remains Unknown. Preserve existing measured DownloadProgress behavior once transfer starts; an owner-compatible status implementation is still required, with no new public property assumed available.

Only that same explicit Check may also read bounded official Git-tree metadata for the exact candidate commit. Use finite request, response-size, item-count and time limits; require complete, non-truncated membership and verified documentation/package and archive boundaries before summing relevant blob sizes. Missing sizes, unsupported entries, uncertain exclusions or incomplete membership produce Unknown; never extrapolate a partial tree or use repository-wide storage statistics. Label a supported sum Approximate uncompressed documentation/source file bytes, not compressed transfer size, installed allocation or total required disk space. Do not infer a compression ratio. If compressed transfer length remains unavailable, continue to show Download size unavailable beside that separately labelled source-byte estimate; extracted-size evidence and temporary headroom remain separate. This metadata alternative does not authorize archive-body acquisition or change startup, opening, confirmation or target boundaries. Owner validation must establish the actual bounded mechanism before it is claimed available.

Source/version and size display authorize no content acquisition, replacement or new remote-check trigger. Preserve the same manual Update action, one cancel-default confirmation before archive acquisition, the exact managed folder, three Copilot file replacements and the portable AGENTS.md managed block. A separately selected Codex guide installation retains its own confirmation. Add no preview action, second confirmation, new schema field or project receipt. When the confirmed operation resolves a different candidate from an earlier check, clear mismatched values before transfer rather than presenting the earlier estimate as current. A compatible owning implementation and source-matched acceptance must establish actual UI/metadata behavior before it is described as available.

### Existing installation transition

For the service transition, the minimum passive Companion adapter is **0.15.0** and the minimum God owner is **0.29.0**. Use the current catalogue for the newer published immutable targets. Either order is supported: the adapter with older God reports the missing owner; new God with a pre-adapter Companion blocks competing content actions and installs the old public operation guard when available. Existing active legacy content work also blocks package changes. Package updates alone never replace Commandments, AI routes, saved consent or preferences.

The adapter retains UPM ID `com.geurts.gameforge.documentation`, assembly `Geurts.GameForge.Documentation.Editor`, public `DocumentationIntegration`, `Geurts.GameForge.Commandments.CommandmentsIntegration` and `BuildForgeIntegration`, and the legacy window script GUID. Its restored window is only a handoff notice. God suppresses its legacy aliases while an old implementation owns those aliases. After both updates there is one content controller and no duplicate menu/command registrations.

The catalogue marks the adapter `compatibilityOnly: true`: it is available as an update for existing installations but excluded from fresh installs and Install All. Keep it while custom Editor assemblies reference the old API; migrate those references to God's Editor assembly and supported APIs, then remove it through UPM. No automatic custom-code or guide rewrite is allowed. Existing God GUIDs and retained adapter identities remain stable; moved internal scripts receive new God GUIDs so both old packages can coexist during transition.

Keep local edits outside the five managed targets or preserve them manually before accepting content replacement. Never rewrite AGENTS.md on startup, migrate the older GeurtsGameForgeDocumentation folder, or touch Docs/GameDesign. Confirmed schema-4 content actions apply only the portable managed-block exception below. See [v0.41.0 migration](../Migrations/v0.41.0.md) for the exact transition and ownership map.

### Current action, confirmation and legacy automatic callers

The content action remains exactly **Update Geurts Game Forge Commandments**. It must show the one cancel-default confirmation before archive acquisition, including on the first manual content installation. Every replacement requires a current explicit user Update action and that invocation's confirmation. There is no saved-consent or God-opening exception. A manual God package installation or Update All never implies content consent. Content and package operations share busy guards; a package update is not a content update. Missing/incompatible APIs report an actionable update explanation and never create a second implementation.

The Brick Contract owns the prohibition on automatic installed-package/content updates and the unchanged read-only checking boundaries. Previously saved consent, including `commandments_schema_3`, cannot authorize acquisition or replacement. Preserve compatible stored fields, the existing module preference key and schema-3 successful-commit key without resetting unrelated data; compatibility does not revive the old permission.

The existing public UpdateCommandmentsAutomaticallyAsync(Func<bool> stillAuthorized) and its bridge/controller callers must refuse automatic update attempts before archive acquisition or target mutation, even when the callback returns true. Retain callable signatures where compatibility requires them and report that an explicit Update is required; do not pretend that a blocked update succeeded or implement another updater. Supported explicit Update entry points still enforce the same confirmation, target validation, cancellation/failure rules and operation guards. A retry needs a new user action and confirmation. No automatic repair or rollback is authorized.

Read-only metadata checks keep their existing explicit or opted-in deliberate God-opening triggers; they never chain into acquisition or replacement. This policy adds no startup, restored-window, option-toggle or AI-session check. Published God behavior must be verified separately: the old automatic API is implementation evidence, not permission to use it. See the [owning implementation coordination record](../Migrations/v0.64.0.md).

## 2. Closed Data Contract

`GeurtsCommandmentsCompanionContract.json` is the smallest closed data contract for this lifecycle. It names only:

- the official source and exact archive selection;
- the one project-local documentation destination;
- the entries required during basic candidate validation;
- the Update action and confirmation targets; and
- the three exact Copilot mappings and the Agent-technique-to-root-managed-block mapping.

It is not a general setup-plan format, script manifest, extensible task engine, or permission catalogue. An implementation must reject an unsupported schema, a missing or unknown field, a duplicate mapping or target, an unsafe validation path, or any source, destination, template, target, action label, or confirmation behavior that differs from the supported schema contract. It must not discover additional work from repository contents.

Because the confirmation occurs before archive acquisition, a schema-4.0.0 service must carry this exact supported destination, five-target list, and four template-to-target mappings for the dialog and mutation boundary. After confirmation and download, it must parse the archive's contract and require the pre-approved source selection, destination, action, confirmation behavior, target paths and effects, template paths, target paths, and mapping order before the first project mutation. The earlier approval does not authorize a changed or expanded managed target set. `packageVersion` and `validationEntries` follow the forward-compatible rules in the next paragraph rather than being pinned to the initial v0.11.0 values.

`packageVersion` is source-release metadata, not a companion compatibility gate: it must be a valid version and exactly match the AGENTS.md package version in the same archive, but a later package version alone must not require a companion release while schema 4.0.0 remains supported. `validationEntries` is the archive's closed current completeness list; a schema-4.0.0 consumer may read a later list rather than pinning v0.11.0, but every entry must be unique, safe, readable, and archive-root-relative before mutation. Validation entries grant no project-read or project-write authority. Mapping `template` values are also archive-root-relative; `destination.projectRelativePath`, confirmation `path` values, and mapping `target` values are Unity-project-root-relative. All contract paths use `/` separators and contain no rooted path, empty segment, `.` segment, or `..` segment.

## 3. Project and Source Boundaries

The production source is:

```text
Repository: https://github.com/Geurtsy/GeurtsGameForge_Commandments.git
Branch: main
Selection: archive of the exact resolved main-head commit
```

The managed project-local documentation destination is exactly:

```text
<ProjectRoot>/GeurtsGameForgeCommandments/
```

The companion treats that destination as logically read-only managed content. Logical read-only status is a usage and ownership rule, not permission to set Windows read-only attributes. Users and automated tools should not maintain local changes there. A confirmed Update discards every local addition, deletion, and edit inside the destination without inspecting or preserving drift.

The three managed project AI targets are exactly:

```text
<ProjectRoot>/.github/copilot-instructions.md
<ProjectRoot>/.github/instructions/geurts-unity.instructions.md
<ProjectRoot>/.github/instructions/geurts-game-design.instructions.md
```

Within the companion Update, this technique owns complete replacement of those three files from the exact template mappings in the selected contract. The action does not merge managed regions, preserve content in those files, honor a native-entry opt-out, migrate legacy content, or invoke `ManageGeurtsAgentInstructions.ps1`. If `.github/` or `.github/instructions/` is absent, the companion may create only the missing parent directories required to materialize the listed targets. It must preserve every unlisted file and directory within those parents.

The fourth route maps `GeurtsTechniques/GeurtsAgentTechnique.md` to `<ProjectRoot>/AGENTS.md` with effect `replace-managed-block`. Extract its one current portable-root template; never copy the complete technique into the project guide. Apply the [Agent owner's portable onboarding](GeurtsAgentTechnique.md#portable-project-root-onboarding), including preservation, conflict, concurrency and verification rules and its bounded adjacent temporary-file exception for atomic replacement. Preflight the root guide before the first destructive mutation. This is required on initial installation and every confirmed Update; existing matching routes remain unchanged. Its relative route starts at `./GeurtsGameForgeCommandments/AGENTS.md`, the normal entry point, including regular game-design conversations.

Every other project path is outside the lifecycle. In particular, the companion must not enumerate, inspect, create, validate, hash, modify, or delete anything under:

```text
<ProjectRoot>/Docs/GameDesign/
```

Merely copying the scoped game-design instruction template to its listed target does not authorize access to any path matched by that template.

## 4. Offline Startup and Explicit Metadata Checks

On each normal Unity project launch or open, the companion must not check remote metadata, refresh a catalogue or open an update popup. Restoring a dashboard must not schedule checks. Opening the Commandments menu or embedded view stays offline. Only an explicit metadata check, a currently confirmed Update, or a read-only check under the existing opted-in deliberate God-opening boundary in section 1 may request the official repository's current `main` head commit; it compares that remote commit ID with one persistent companion-owned last-successful-installed commit value for this Unity project, held outside the Unity project filesystem and outside the installed UPM package, for example in host or Editor preference storage. The value must be keyed by a Unity-provided project identity or normalized project-root path derived without reading project content; a value for one project must never suppress availability in another. The companion must not create a project file or project path for this value. The check must not download an archive, inspect the managed documentation copy, inspect any AI target, mutate a managed project target, execute setup work, or synchronize content. A skipped, failed, or unavailable request is non-blocking.

An Update is available when the last-successful-installed commit value is missing or differs from the remote `main` head commit. Matching values mean only that the authoritative source has not advanced since the last fully successful companion Update; they do not validate or certify mutable local files. When the remote commit is unavailable, availability is unknown. The explicit Update action remains available in every state.

Ordinary AI-session initialization performs no additional remote check.

The last-successful-installed value contains only the exact commit ID selected by the most recent Update that completed and verified all five managed targets. It is comparison-only, non-authoritative, and non-blocking. It is not a receipt, package-version record, compatibility state, local-integrity assertion, drift record, backup pointer, rollback marker, recovery metadata, journal, or state-machine gate. Its write is attempted only after full managed-target success and never authorizes, blocks, repairs, or expands project mutation. If persistence fails, the managed-target Update remains successful, the companion reports a comparison-state warning, and a later explicit check may offer the same Update again. An implementation must not claim that mutable local files are certified current merely from this value or from package-version ordering.

### Troubleshooting explicit checks and updates

| Problem | Safe next step |
|---|---|
| HTTP 403/429 or a stated rate limit | Read the reported reason and retry time; wait for the service limit to reset, then start a new explicit check or confirmed Update. A 403 without a rate-limit explanation may instead be access denial. Do not repeatedly retry or invent successful availability. |
| Repository access/authentication failure | Verify the exact official repository and the user's existing Git access for package/release operations. Commandments content is public; never paste tokens into project files, URLs, logs or shared reports. Resolve access outside Forge, then retry explicitly. |
| Offline, DNS, proxy, TLS or connection failure | Continue reading the local Markdown copy or God's offline reader. Restore the connection through the normal host/network setup, then choose a new explicit action. Unknown availability is not up to date. |
| Candidate/schema/path validation failure before replacement | Keep the existing managed targets. Report the failing entry/reason; obtain a compatible published God/content release or a shorter supported workspace for new content. Do not bypass validation or move user content automatically. |
| Interrupted/failed replacement after mutation started | Treat the managed copy/routes as potentially incomplete or mixed. Preserve wanted user content manually outside the four targets, then run another user-invoked Update with the same cancel-default confirmation. No automatic repair, retry, backup or rollback is authorized. |
| Unity is compiling/importing, a package request is active, or a legacy Companion competes | Wait for the owned work to finish and resolve the reported blocker. Use the current catalogue's God/passive-adapter transition when required, then explicitly retry. Do not launch a second updater. |
| Content succeeded but saving the comparison commit failed | Content remains successful; report the comparison warning. A later explicit check may offer the same Update again. The comparison value never certifies local integrity. |

Troubleshooting adds no network request, authentication mechanism, mutation target or consent exception. Keep the exact failure visible in the owning status even when optional logging is unavailable.

## 5. Explicit In-Editor Update

The companion exposes exactly one lifecycle action:

```text
Update Geurts Game Forge Commandments
```

Selecting it immediately shows one confirmation dialog. There is no earlier preview, dry run, check phase, setup screen, or second confirmation. Cancel is the initially focused and default response. Closing or dismissing the dialog, pressing Escape, or otherwise declining must cause no network or filesystem change from the Update action.

The confirmation must identify the four destructive replacements and the preservation-based root route, with no implied broader scope:

```text
GeurtsGameForgeCommandments/                                                     entire folder replaced
.github/copilot-instructions.md                                                   entire file replaced
.github/instructions/geurts-unity.instructions.md                                 entire file replaced
.github/instructions/geurts-game-design.instructions.md                           entire file replaced
AGENTS.md                                                                        portable managed block; outside bytes preserved
```

It must state that every local change in the four complete-replacement targets will be overwritten and lost, that root AGENTS.md preserves instructions outside its managed block, that there is no backup or rollback, and that `Docs/GameDesign/` and every unlisted project path will not be accessed or changed.

No archive acquisition or project mutation may begin before affirmative confirmation.

## 6. Confirmed Update Sequence

After affirmative confirmation, the companion performs this bounded sequence:

1. Resolve the official repository's current `main` head commit and capture its exact commit ID.
2. Download an archive pinned to that exact commit into a temporary location outside the Unity project. Do not require a checksum or content-digest match; apply the Brick Contract source/release/download validation policy.
3. Perform basic pre-mutation validation: confirm the configured official source, the selected exact commit, safe relative archive paths, supported regular-file and directory entries, absence of Git metadata, readability of every contract-listed validation entry, readable single-authority entry `AGENTS.md`, support for contract schema 4.0.0, and equality between the contract and AGENTS.md package versions.
4. Delete any existing `<ProjectRoot>/GeurtsGameForgeCommandments/` and directly materialize the complete validated archive tree at that exact destination. The result contains no `.git` metadata or continuing repository, worktree, branch, remote, or synchronization connection.
5. Directly replace each of the three AI target files with the bytes of its mapped template from the same validated candidate. Create only a missing `.github/` or `.github/instructions/` parent needed for those exact files.
6. Install or refresh the root portable managed block using the reviewed pre-mutation target state. Preserve its UTF-8 BOM, newline style and every byte outside the block; reject concurrent changes. Atomically replace only that guide and verify the complete expected result. Verify that the documentation destination, all three Copilot files and root route were written successfully.
7. After every managed-target verification passes, report the content Update as successful and attempt to write the selected exact commit ID as the companion-owned last-successful-installed value. If that comparison-state write fails, report a warning and allow a later explicit check to offer the Update again; do not reclassify, undo, or repair the successful five-target installation.
8. Remove temporary acquisition content on a best-effort basis. It is never a backup, rollback source, quarantine, journal, recovery state, or prerequisite for a later Update.

Validation must finish before the first destructive project mutation. After mutation begins, any failure or interruption may leave the documentation destination or one or more AI targets missing, incomplete, or from different attempts. The companion reports failure plainly and never reports partial completion as success. The only retry is another user-invoked Update with the same confirmation; there is no automatic repair or recovery flow.

## 7. Forbidden Behavior

There is no automatic-update exception. These exclusions apply even after an explicit Update confirmation. Documentation Update must not:

- automatically download, install, replace, repair, or synchronize documentation or AI routes on Unity open;
- scan for or execute `.bat`, `.cmd`, `.ps1`, or any other script from either the documentation package or the Unity project;
- run folder creation, GDD scaffolding, GDD manifest maintenance, `.gitignore` provisioning, native-entry management, migration, or any other setup action beyond the declared root managed block;
- inspect or preserve local drift in the documentation destination or three managed AI targets;
- create a preview, dry run, backup, snapshot, rollback, quarantine, journal, recovery gate, last-valid copy, merge, opt-out, or migration path for the four complete replacements; the declared root managed block retains its preservation rules;
- modify any project file beyond the documentation destination, three Copilot files and root AGENTS.md managed block; or
- treat a newly discovered repository file, script, manifest entry, or directory as executable work.

The complete documentation tree is copied as inert content. The presence of tools within that tree does not authorize their execution.

## 8. AI Routing Limitation

The three Copilot files and portable root AGENTS.md route supported tools to `GeurtsGameForgeCommandments/AGENTS.md`, which directly selects the required specialist owners. They do not make every AI product obey the documentation automatically.

Each source template explicitly tells an agent to read that installed entry before any Geurts Game Forge project work and to treat the installed, AGENTS-selected documentation as the source of truth for the work. The companion copies that instruction only through the four declared mappings and does not discover or alter any other agent configuration.

An AI tool must support the applicable native instruction file or be explicitly instructed to read and follow `AGENTS.md`. Tools that ignore those instruction surfaces may not discover or follow the Geurts documentation. The companion must present this limitation accurately and must not claim universal AI control or compliance.

<!-- GEURTS-SECTION:BEGIN FORGE-DEVELOPMENT-ONLY -->
## 9. Conformance

A conforming companion:

- is implemented in God's existing Windows Editor assembly outside this content repository, retaining God's separately installed licensed Odin Inspector and Quantum Console assemblies; the optional passive adapter owns no independent service;
- performs no remote checks or catalogue refresh at Unity startup or when restoring a window; explicit metadata checks never mutate managed targets;
- reports an Update available when its comparison-only last-successful-installed commit value is missing or differs from the remote head, and attempts to write that value only after all five managed targets verify successfully;
- exposes the one exact in-Editor Update action and one cancel-default confirmation listing the documentation folder, three Copilot files and preserved root guide;
- acquires and validates one exact-commit archive only after confirmation;
- directly replaces the complete documentation destination followed by the three exact Copilot files and preserved root managed block;
- reports success only when the documentation copy and all four route targets are complete;
- treats the managed documentation copy as logically read-only and discards local edits on confirmed Update;
- never accesses `Docs/GameDesign/`, executes scripts, performs setup, or changes any unlisted project file; and
- explains the native AI routing limitation without promising universal enforcement.
<!-- GEURTS-SECTION:END -->

## Separate Codex guide installation

The AGENTS.md Technique owns the separate **Install Codex guide** action. Schema-4 content installation and Update include the portable project-root managed block. The separate selected-folder action remains available for a user-selected guide. The user chooses a folder and confirms replacement of only its AGENTS.md; that guide points directly to the installed AGENTS.md. No guide is created on startup or shipped as a standalone template; the package-root AGENTS.md is the documentation authority. Angels owns this helper; God navigates to the installed owner and its compatibility setup API forwards to Angels. Missing Angels reports an actionable owner explanation. The supported installer and template rules remain in the AGENTS.md Technique. Earlier Companion 0.14.0 introduced schema-3.0.0 support. Schema 2 consent is not valid for the renamed target.

## Independent module preference

God 0.29.0 exposes **Module enabled** in its Commandments view and public **ModuleEnabled**, **SetModuleEnabled(bool)** and **ModuleToggleUnavailableReason** Editor integration members. These retain the preference introduced by Companion 0.12.0 and the API previously used by God 0.24.0; the passive adapter forwards to this same service. The preference defaults on and is keyed by the normalized Unity project root in Editor preference storage, outside the project filesystem and installed package. It is independent of the last-successful commit signal and automatic-update consent. Turning it off blocks new metadata checks, content updates and setup writes, including queued window actions; installed package, guidance, routes and existing saved preferences remain untouched. Active Commandments Companion, host or Unity work must finish before switching; do not cancel in-flight work or introduce cleanup/deletion. Its window remains reachable for information and re-enabling. Turning it on starts no network or installation work. Preserve the normal explicit menu/check actions and all Update consent, validation and five-target boundaries. This preference does not change the active contract or its Update target set.

## Secondary standalone documentation routes

Game Forge integration through God is the primary supported path. BigBang's handoff never exempts God or its Commandments service from licensed Odin Inspector and Quantum Console. The passive adapter remains vendor-free because it only forwards to God; it is not an independent content installer.

The secondary standalone Windows documentation installer requires neither Odin Inspector nor Quantum Console, God, BigBang or Unity packages. It must install the complete documentation package and managed AI instruction files without installing additional software or packages. Do not invent an executable, repository or path for an unimplemented route.

Two distinct standalone modes must not be conflated:

- **Existing preservation installer:** [StandardsOnly installer 1.0.0](../Tools/StandardsOnlyInstaller/README.md) is the verified versioned offline artifact. It carries documentation 0.61.1, creates a complete initial copy and preserves a managed block in root AGENTS.md. It refuses differing existing documentation and does not replace Copilot routes. Its current behavior is not the replacement mode below. Preserve its immutable archive and own consent/preservation rules.
- **Approved replacement requirement; implementation not verified:** a future standalone replacement mode uses exactly the current schema-4 documentation folder, three Copilot files and preserved root route listed in sections 3 and 5, with the same template bytes and one cancel-default confirmation before acquisition or mutation. The confirmation lists every exact target, loss of all local additions/edits, and no backup or rollback. There is no earlier preview/dry run or second confirmation. Declining changes nothing. Validate the complete candidate and unchanged supported target contract before replacement; report success only after all five targets verify. An interrupted replacement is partial/failed, never successful or automatically repaired. Every unlisted path stays untouched and uninspected, particularly Docs/GameDesign. Only necessary missing route parents may be created. The portable root AGENTS.md managed block belongs in this same confirmation and must verify before success. Separately selected guide destinations retain their own explicit action.

This specification does not implement or release a replacement installer, grant startup/update consent or certify an unreleased God implementation or modify frozen installer artifacts or the legacy manual manager. Standalone adoption remains secondary and does not block the primary Forge workflow. Verify an owning implementation and its acceptance evidence before presenting replacement mode as available.

## Single-entry consumer adoption

Package 0.68.0 makes AGENTS.md the only startup authority. The contract adds AGENTS.md to validationEntries while retaining both legacy redirect paths, schema 3.0.0, source, destination, confirmation and three route mappings. A consumer must accept package-root AGENTS.md as inert content, read its version/registry declaration, and validate the current v1.4.0 route templates without requiring the retired two-file authority chain. Existing God/Angels releases must be checked in their owning source; this documentation change alone does not establish their compatibility. Current Codex guide templates route directly to AGENTS.md. Exact historical guide payloads remain under LEGACY markers solely for recognition and migration; their old entry paths reach the authority through compatibility redirects. The passive adapter forwards to God and needs no independent startup resolver. No consumer or installed content updates automatically.

## Schema-4 root-route adoption

Schema 4 adds the mandatory portable root managed block to confirmed Commandments installation and Update. Publish compatible God and Angels consumers before the schema-4 content feed. God must accept schema 3 with its original boundaries and schema 4 with exactly five confirmation targets; an older consumer must reject schema 4 before mutation. Existing installations require explicit package and content updates. No package installation, startup or saved consent authorizes content installation. The immutable StandardsOnly installer 1.0.0 remains historical and retains its own root routing and documentation 0.61.1; it is not the current schema-4 installer.
