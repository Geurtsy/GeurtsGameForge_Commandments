<!-- GEURTS-AUDIENCE: AI-READ -->
# Geurts Game Forge Commandments

**Version:** 0.81.261
**Unity minimum:** Unity 6.6 (6000.6.3f1) or newer
**Status:** Draft normative package; publication and implementation evidence are separate
**Audience:** AI agents only
**Documentation source repository:** `Geurtsy/GeurtsGameForge_Commandments`

Start at [AGENTS.md](AGENTS.md), the sole startup and package resolver; this optional index does not select additional reading. Source contributions also follow [CONTRIBUTING.md](CONTRIBUTING.md).

Documentation is exclusively for AI agents. AI efficiency is the first documentation-design priority: concise deterministic guidance, one owner per rule, minimum task-relevant context and accurate evidence. Preserve exact constraints and safety/ownership boundaries. The separate runtime technical priorities are unchanged.

## Task index

| Task | Selected owner or index |
|---|---|
| Determine the primary game-platform scope and its exceptions | [Manifest primary game target](AGENTS.md#13-primary-game-target) |
| Select a supported render pipeline or resolve Unity rendering dependencies | [Unity owner](GeurtsTechniques/GeurtsUnityTechnique.md#supported-render-pipeline-and-official-unity-packages) |
| Apply any approved Game Forge change, including BigBang | [Documentation Maintenance Technique](GeurtsTechniques/GeurtsDocumentationMaintenanceTechnique.md) |
| Select and use a brick | [Brick AI Usage Guide](GeurtsTechniques/GeurtsBrickUsageGuide.md), [Brick Contract](GeurtsTechniques/GeurtsBrickContract.md), [Catalogue](GeurtsTechniques/GeurtsBrickCatalogue.json) |
| Set up Multiplayer with Steam built in | [Multiplayer owner](GeurtsTechniques/GeurtsMultiplayerTechnique.md#multiplayer-kit-and-built-in-steam-support), [availability and setup](GeurtsTechniques/GeurtsMultiplayerTechnique.md#availability-setup-and-owner-handoff) |
| Apply the current-action update requirement | [Brick Contract](GeurtsTechniques/GeurtsBrickContract.md#explicit-updates-only), [Companion consent](GeurtsTechniques/GeurtsCommandmentsCompanionTechnique.md#current-action-confirmation-and-legacy-automatic-callers), [owner adoption](Migrations/v0.64.0.md) |
| Install or update managed Commandments | [God-owned service and secondary standalone requirements](GeurtsTechniques/GeurtsCommandmentsCompanionTechnique.md) |
| Native routing or separately selected Codex guide | [AI Agent Setup](GeurtsTechniques/GeurtsAIAgentSetupTechnique.md), [AGENTS.md Technique](GeurtsTechniques/GeurtsAgentTechnique.md) |
| Forge-owned Editor presentation | [Editor UI Theme Technique](GeurtsTechniques/GeurtsEditorUIThemeTechnique.md), [Editor Appearance Technique](GeurtsTechniques/GeurtsEditorAppearanceTechnique.md) |
| Naming, code symbols or commands | [Naming](GeurtsTechniques/GeurtsNamingTechnique.md), [Code](GeurtsTechniques/GeurtsCodeTechnique.md), [Commands](GeurtsTechniques/GeurtsCommandsTechnique.md) |
| Source validation and publication | [CONTRIBUTING.md](CONTRIBUTING.md) and the validation section below |

The folder definition JSON `canonicalPath` property remains a legacy serialized compatibility key; documentation uses `Required package path`.

Installed Forge packages/bricks and managed Commandments/documentation must never update automatically. Every update requires a current explicit user Update action and the owning confirmation. Saved consent and deliberate God menu openings are not exceptions. Existing read-only checks retain their trigger/consent boundaries; this does not stop authorized background game-change integration/publication. Documentation publication does not patch older installed God behavior.

Current brick versions and immutable installation sources belong only in the Catalogue. The usage guide records pinned source evidence, not alternative installation targets. Planned features are unavailable. Documentation validation does not certify Unity compilation, native services, rendered interfaces or gameplay.

Multiplayer is released. Its installation includes the newest verified compatible FishNet and Steamworks.NET dependencies plus bundled FishySteamworks. The released standalone Steam brick remains available for its separate platform services and release preparation; it is not an optional multiplayer transport kit. See the Multiplayer owner for required dependencies, shared native ownership and outstanding implementation evidence.

## Installing Forge: BigBang or manual

Use Windows, Unity **6000.6.3f1 or newer**, and the [current catalogue](GeurtsTechniques/GeurtsBrickCatalogue.json) for published package versions and exact Git installation sources. Do not install floating branches, duplicate vendor imports or the passive Companion adapter in a fresh project.

### BigBang installation

1. In Unity Package Manager, choose **Add package from Git URL** and paste the catalogue's exact BigBang `source`. Open **Tools > Geurts Game Forge > BigBang**.
2. **Install required libraries:** acquire licensed Odin Inspector and Quantum Console through their supported distributions and import them. Package presence does not prove licence ownership.
3. **Install required Steam API:** use BigBang's explicit Steamworks.NET acquisition action. Preserve an existing supported wrapper; resolve incompatible or duplicate imports before continuing.
4. **Verify all prerequisites:** run the local check and resolve its findings. Steam need not be running; no login, AppID or native initialization is required for this check.
5. **Get latest God source**, then **Install and verify God**. Wait for UPM resolution and successful compilation. A downloaded package or completed UPM request alone does not establish readiness.
6. **Continue with God** using the explicit handoff. The new manual-only update requirement needs a matching God implementation; verify the installed version against the owner adoption record. Layout preferences remain a separate subject. Installation does not acquire Commandments or create scenes.

### Manual installation

1. Import licensed Odin Inspector and Quantum Console into the same Unity project. Follow each vendor's supported installation, avoiding duplicate imports.
2. Install **Steamworks.NET** through UPM using the official package subpath and immutable wrapper reference verified by the current BigBang release. Follow [Steam prerequisite installation](GeurtsTechniques/GeurtsSteamIntegrationTechnique.md#package-prerequisite-and-installation) and the pinned BigBang owner's `Documentation~/SteamPreparation.md` for its tested reference and local API/native-plugin checks. Do not add Git URLs to a package's `package.json.dependencies`.
3. In Package Manager, choose **Add package from Git URL** and paste God's exact `source` from the catalogue. God is at its repository root; do not add `?path=/Packages/...`. Wait for resolution and successful compilation, then verify the resolved identity, version and commit.
4. Open **Tools > Geurts Game Forge > Game Forge God**. Inspect local prerequisite/setup findings and address unresolved errors before continuing.

### Continue after either route

1. Open **View Commandments** in God. Explicitly choose **Update Geurts Game Forge Commandments** and review its cancel-default confirmation: it replaces the complete managed Commandments folder and exactly three AI routes. Preserve any wanted edits outside those targets before accepting. Package Update and Update All do not acquire content.
2. In **Build Forge**, inspect local foundation readiness, then explicitly run the bootstrap setup when ready. God owns the retained bootstrap scenes. Install optional Angels project tools or Diagnostics console tools only when needed; FMOD remains optional.
3. For an existing Companion installation, update it to the passive adapter's exact current catalogue source, alongside a compatible God update. Either order is supported with the service's competition guards. Keep the adapter while custom Editor assemblies reference its legacy APIs; migrate those references manually before removing it. See the [service transition](GeurtsTechniques/GeurtsCommandmentsCompanionTechnique.md#existing-installation-transition). No installation or package update rewrites custom code, guides or game design.


## Separate actions and secondary routes

Angels owns **Install Codex guide**. Documentation Update replaces the complete `GeurtsGameForgeCommandments/` folder and exactly three Copilot routes and the portable root AGENTS.md managed block after one cancel-default confirmation. Existing project instructions outside the root block are preserved. Every unlisted path stays untouched; content Update must not inspect or modify `Docs/GameDesign/`.

Game Forge integration is the primary supported workflow. The optional [StandardsOnly profile](GeurtsTechniques/GeurtsStandardsOnlyTechnique.md) applies general standards without Forge packages; Steam, Odin Inspector and Quantum Console remain optional in that profile. The [existing offline Windows installer](Tools/StandardsOnlyInstaller/README.md) preserves its immutable 1.0.0 artifact and pinned documentation 0.61.1. It is an initial preservation installer, not the separately approved managed-replacement requirement. Neither standalone route installs additional software or packages. Do not claim the requested replacement implementation is available.

Package tools are inert content. The legacy manual manager does not implicitly create or update `Docs/GameDesign/`. Its separate positive `-IncludeGameDesignScaffolding` and `-UpdateGameDesignManifest` options remain owned by AI Agent Setup; they are not part of content Update. Folder setup and other project tools require their own explicit action and owner checks.

## Reading modes and history

Use the AGENTS.md task selection before its audience/section reader. Read AGENTS.md in full. Retrieve only relevant file/version and section-condition records from the AGENTS-owned GeurtsTechniques/GeurtsDocumentationRegistry.json, preferably through the local reader Preview. Preview is metadata, not rule reading. Without PowerShell, apply the AGENTS.md plain-file fallback. GameUse includes selected shared rules; ForgeDevelopment also includes relevant maintainer sections. The legacy HUMAN-ONLY tag means optional historical/reference content, not a secondary human audience. It and IncludeHuman keep their compatible spelling. Templates and exact contracts retain their payloads.

Historical release records are in [History/Changelog.md](History/Changelog.md) and the [archived 0.62.19 README](History/README-0.62.19.md). History is non-normative and never routine onboarding. Existing migrations apply only when the task selects the corresponding transition.

<!-- GEURTS-SECTION:BEGIN FORGE-DEVELOPMENT-ONLY -->
## Source-Repository Validation

From a source checkout, run the read-only package validator; select the isolated regression harness through [CONTRIBUTING.md](CONTRIBUTING.md) only when required; neither command accepts or mutates a real Unity project:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\Tools\ValidateGeurtsDocumentation.ps1"
```

PowerShell 7 may replace `powershell` with `pwsh`. The validator checks package, registry, authority, lifecycle, schema, template, and payload rules without writing repository content. The automation harness uses guarded temporary fixtures outside the checkout and includes negative lifecycle-boundary regressions. Both commands accept `-OutputFormat Json`; `-RepositoryRoot` is an optional explicit source-checkout override.

**Before catalogue publication**, also supply the owning Git checkouts for every released entry, including BigBang and the compatibility adapter. For example, from PowerShell:

```powershell
$sources = @('C:/src/God', 'C:/src/Audio') # Extend to every released catalogue repository.
& .\Tools\ValidateGeurtsDocumentation.ps1 -SourceRepositories $sources -OutputFormat Json
```

Each checkout's `origin` must match its catalogue source repository. Fetch the pinned commits and their manifest blobs beforehand; stable release tags must already have been verified against the owning immutable release. The publication gate reads `package.json` and `ForgeCapabilities.json` from those exact commits, regardless of working-tree edits. It rejects identity/version drift, missing or extra required Forge dependencies, unequal minimums, and unavailable catalogue providers. It also checks the manifest's Unity minimum and its catalogue series against the [Brick Contract source gate](GeurtsTechniques/GeurtsBrickContract.md#publish-before-installing-or-updating). Missing evidence is a failure. Every pinned package also passes the [Brick Contract metadata gate](GeurtsTechniques/GeurtsBrickContract.md#unity-package-metadata-release-gate); use its standalone candidate command for a new brick before catalogue registration. It does not fetch, execute package code, change checkouts, acquire documentation or update consumers. Run `Tools/Tests/TestGeurtsBrickSources.ps1` only when its source-validator behavior changes or a concrete risk requires it; the full harness includes it. Normal validation without `-SourceRepositories` remains local and offline.

<!-- GEURTS-SECTION:END -->

<!-- GEURTS-SECTION:BEGIN HUMAN-ONLY -->
## Changelog

### 0.81.261 — 13 December 2026

- Pin GitFlow 0.21.3 for exact checkout verification after native line-ending rewrites.

### 0.81.260 — 13 December 2026

- Catalogue Compatibility 0.6.10 and link its native prerequisite admission and compiler evidence.

### 0.81.259 — 12 December 2026

- Pin GitFlow 0.21.2 for single-launch verification with standard Git LFS hooks.

### 0.81.258 — 12 December 2026

- Pin GitFlow 0.21.1 for disjoint Unity dependency reconciliation during checkout sync.

### 0.81.257 — 12 December 2026

- Pin GitFlow 0.21.0 for opt-in single-launch Unity validation with lease-fenced recovery.

### 0.81.256 — 12 December 2026

- Pin GitFlow 0.20.21 for guarded stale Unity bundle-version recovery during local checkout sync.

### 0.81.255 — 12 December 2026

- Pin GitFlow 0.20.20 for Windows Unity directory-monitor handling during prepared-package validation.

### 0.81.254 — 12 December 2026

- Pin Multiplayer 0.7.2 for fresh Steam sessions after Unity Play Mode stops.

### 0.81.253 — 6 December 2026

- Pin GitFlow 0.20.19 for actionable publisher workspace diagnostics.

### 0.81.252 — 6 December 2026

- Pin GitFlow 0.20.18 to publish the final receipt and release the lease together.

### 0.81.251 — 6 December 2026

- Pin GitFlow 0.20.17 for faster ownership recovery request reads.

### 0.81.250 — 6 December 2026

- Pin GitFlow 0.20.16 for faster first retry after a brief publisher remote outage.

### 0.81.249 — 6 December 2026

- Pin GitFlow 0.20.15 for safe local main synchronization when Windows locks an incoming file.

### 0.81.248 — 6 December 2026

- Pin GitFlow 0.20.14 for a guarded recheck at the end of the recorded lease observation window.

### 0.81.247 — 6 December 2026

- Pin GitFlow 0.20.13 for grouped Unity metadata reads during scoped previews and capture.

### 0.81.246 — 6 December 2026

- Pin GitFlow 0.20.12 for recovery of a validation checkpoint saved before its first push.

### 0.81.245 — 6 December 2026

- Pin GitFlow 0.20.11 for faster bounded queue-history reads on publisher startup.

### 0.81.244 — 6 December 2026

- Pin GitFlow 0.20.10 for faster verified local main catch-up.

### 0.81.243 — 6 December 2026

- Pin GitFlow 0.20.9 to reduce guarded idle polling overhead.

### 0.81.242 — 6 December 2026

- Pin GitFlow 0.20.8 for recovery after an interrupted Windows validation.

### 0.81.241 — 6 December 2026

- Pin GitFlow 0.20.7 for the fresh publisher dependency and startup guide.

### 0.81.240 — 6 December 2026

- Pin GitFlow 0.20.6 to supply diagnostics from failed compiler qualification to repair.

### 0.81.239 — 6 December 2026

- Pin GitFlow 0.20.5 to restore declared tracked version outputs before repair.

### 0.81.238 — 6 December 2026

- Pin GitFlow 0.20.4 to refresh metadata for byte-identical restored files before fast-forward.

### 0.81.237 — 6 December 2026

- Pin GitFlow 0.20.3 for bounded recovery of unconfirmed initial claims.

### 0.81.236 — 6 December 2026

- Pin GitFlow 0.20.2 to reserve the evidence cache for reusable specialist checks.

### 0.81.235 — 6 December 2026

- Pin GitFlow 0.20.1 for durable local checkout preservation.

### 0.81.234 — 6 December 2026

- Pin GitFlow 0.20.0 for guarded Windows publisher task setup.

### 0.81.233 — 6 December 2026

- Pin GitFlow 0.19.34 for faster full compiler qualification on compatible hosts.

### 0.81.232 — 6 December 2026

- Pin GitFlow 0.19.33 for continued polling after an initial lease claim timeout.

### 0.81.231 — 5 December 2026

- Pin GitFlow 0.19.32 for prepared dependency checks before queue claims.

### 0.81.230 — 5 December 2026

- Pin GitFlow 0.19.31 for early local queue polling.

### 0.81.229 — 5 December 2026

- Pin GitFlow 0.19.30 for bounded-memory local submission backups.

### 0.81.228 — 5 December 2026

- Pin GitFlow 0.19.29 for fewer Git reads during version assignment.

### 0.81.227 — 5 December 2026

- Pin GitFlow 0.19.28 for fewer Git reads when reusing a clean publisher workspace.

### 0.81.226 — 5 December 2026

- Pin GitFlow 0.19.27 for bounded batch verification of native recovery receipt attachments.

### 0.81.225 — 5 December 2026

- Pin GitFlow 0.19.26 for licensed recovery of retired cursor fields in Unity scenes.

### 0.81.224 — 5 December 2026

- Pin GitFlow 0.19.25 for licensed recovery of registered derived Unity asset conflicts.

### 0.81.223 — 5 December 2026

- Pin GitFlow 0.19.24 for more efficient local checkout preservation scans.

### 0.81.222 — 5 December 2026

- Pin GitFlow 0.19.23 for bounded receipt and gate artifact reads.

### 0.81.221 — 5 December 2026

- Pin GitFlow 0.19.22 for a combined main and receipt commit fetch before local synchronization.

### 0.81.220 — 5 December 2026

- Pin GitFlow 0.19.21 for combined source and delivery ancestry before publisher synchronization.

### 0.81.219 — 5 December 2026

- Pin GitFlow 0.19.20 for combined candidate HEAD and merge-marker checks.

### 0.81.218 — 5 December 2026

- Pin GitFlow 0.19.19 for reuse of verified current publisher workspaces.

### 0.81.217 — 5 December 2026

- Pin GitFlow 0.19.18 for a combined lease and remote main read before claim.

### 0.81.216 — 5 December 2026

- Pin GitFlow 0.19.17 for processor-pass repository identity and guard verification.

### 0.81.215 — 5 December 2026

- Pin GitFlow 0.19.16 for combined local checkout identity checks.

### 0.81.214 — 5 December 2026

- Pin GitFlow 0.19.15 for streamlined atomic publication preflight.

### 0.81.213 — 5 December 2026

- Pin GitFlow 0.19.14 for batched control artifact writes.

### 0.81.212 — 5 December 2026

- Pin GitFlow 0.19.13 for bounded published evidence reads.

### 0.81.211 — 5 December 2026

- Pin GitFlow 0.19.12 for exact atomic publication readback.

### 0.81.210 — 5 December 2026

- Pin GitFlow 0.19.11 for idle queue polling and local synchronization.

### 0.81.209 — 5 December 2026

- Pin GitFlow 0.19.10 for bounded parallel compiler qualification.

### 0.81.208 — 5 December 2026

- Pin GitFlow 0.19.9 for parallel preservation checks on large local worktrees.

### 0.81.207 — 5 December 2026

- Pin Compatibility 0.6.8 for licensed source repairs across Windows drives.

### 0.81.206 — 5 December 2026

- Pin GitFlow 0.19.8 for the combined local HEAD check and first-time setup guidance.

### 0.81.205 — 5 December 2026

- Pin GitFlow 0.19.7 to read main and the recent queue receipt together during local sync.

### 0.81.204 — 5 December 2026

- Pin GitFlow 0.19.6 to skip a redundant pull on an already-current publisher checkout.

### 0.81.203 — 5 December 2026

- Pin GitFlow 0.19.5 for a longer bounded heartbeat push allowance.

### 0.81.202 — 5 December 2026

- Pin GitFlow 0.19.4 for faster local checkout preservation scans.

### 0.81.201 — 5 December 2026

- Pin GitFlow 0.19.3 to avoid redundant publisher heartbeats after verified pushes.

### 0.81.200 — 5 December 2026

- Pin GitFlow 0.19.2 for verified local checkout synchronization after a rejected lease release.

### 0.81.199 — 5 December 2026

- Pin GitFlow 0.19.1 for faster publisher polling of integrated requests.

### 0.81.198 — 5 December 2026

- Pin GitFlow 0.19.0 for first-time Unity publisher setup with required local main protection.

### 0.81.197 — 5 December 2026

- Pin GitFlow 0.18.0 and link the portable local push guard for new publishers.

### 0.81.196 — 5 December 2026

- Pin GitFlow 0.17.1 for opt-in recovery after a Codex desktop application update.

### 0.81.195 — 5 December 2026

- Pin GitFlow 0.17.0 and link the guarded local main synchronization workflow.

### 0.81.194 — 5 December 2026

- Pin GitFlow 0.16.3 for exact local lease object verification.

### 0.81.193 — 5 December 2026

- Pin GitFlow 0.16.2 for paced queue heartbeats and bounded lease-only writes.

### 0.81.192 — 5 December 2026

- Pin GitFlow 0.16.1 for faster request reads and bounded lease verification recovery.

### 0.81.191 — 5 December 2026

- Pin GitFlow 0.16.0 and link the agent setup route to the shared native publisher policy.

### 0.81.190 — 5 December 2026

- Pin GitFlow 0.15.0 and describe how a stopped operator can prioritize one exact waiting request with the normal validation gate.

### 0.81.189 — 5 December 2026

- Pin GitFlow 0.14.14 for additive cursor scene and script conflict recovery.

### 0.81.188 — 4 December 2026

- Pin GitFlow 0.14.13 for native C# metadata recovery and new publisher preflight.

### 0.81.187 — 4 December 2026

- Pin Scene Loading 0.7.19 for single-read native scene inventory.

### 0.81.186 — 4 December 2026

- Pin Object Pooling 0.9.11 for reduced particle completion polling.

### 0.81.185 — 4 December 2026

- Pin GitFlow 0.14.12 for reused publication evidence.

### 0.81.184 — 4 December 2026

- Reuse heading and anchor indexes when validating documentation links.

### 0.81.183 — 4 December 2026

- Skip audience-tag checks on Markdown lines that cannot contain a tag.

### 0.81.182 — 4 December 2026

- Pin Audio 0.9.24 for reduced persistent voice maintenance work.

### 0.81.181 — 4 December 2026

- Share the Markdown source scan for audience and preview checks during static validation.

### 0.81.180 — 4 December 2026

- Pin God 0.50.7 for reused diagnostic registration lists.

### 0.81.179 — 4 December 2026

- Pin Diagnostics 0.11.24 for cached Editor history layout and built-in Help.

### 0.81.178 — 4 December 2026

- Pin Save and Load 0.6.14 and record local revision buffer evidence.

### 0.81.177 — 4 December 2026

- Pin Multiplayer 0.7.1 and record bulk scheduler performance and Tugboat checks.

### 0.81.176 — 4 December 2026

- Pin Compatibility 0.6.7 and record the standalone source inventory measurements.

### 0.81.175 — 4 December 2026

- Pin Settings 0.9.12 and record the measured diagnostic summary reads.

### 0.81.174 — 4 December 2026

- Pin Audio 0.9.23 and record the measured ambience zone maintenance.

### 0.81.173 — 4 December 2026

- Pin Scene Loading 0.7.18 and record the measured pool readiness queries.

### 0.81.172 — 4 December 2026

- Pin Diagnostics 0.11.23 and record its measured short history page performance.

### 0.81.171 — 4 December 2026

- Pin God 0.50.6 and record the measured event publication allocations.

### 0.81.170 — 4 December 2026

- Pin Object Pooling 0.9.10 and record its measured frame-maintenance cost after shrink.

### 0.81.169 — 4 December 2026

- Validate up to four pinned catalogue packages concurrently and preserve catalogue-ordered findings.

### 0.81.168 — 4 December 2026

- Pin Steam 0.6.6 with the shared Unity metadata release check.

### 0.81.167 — 4 December 2026

- Pin Automatic Git LFS 0.1.4 with the shared Unity metadata release check.

### 0.81.166 — 4 December 2026

- Pin Scene Loading 0.7.17 and Audio 0.9.22 with the shared Unity metadata release check.

### 0.81.165 — 4 December 2026

- Pin GitFlow 0.14.11 and BigBang 0.9.8 with the shared Unity metadata release check.

### 0.81.164 — 4 December 2026

- Pin Compatibility 0.6.6 and Archangels 0.1.2 with the shared Unity metadata release check.

### 0.81.163 — 4 December 2026

- Catalogue God 0.50.5 for lower-allocation dashboard summaries and committed Unity metadata checks.

### 0.81.162 — 4 December 2026

- Pin Settings 0.9.11, User Interface 0.15.11 and Angels 0.12.15 with the shared committed Unity metadata release check.

### 0.81.161 — 4 December 2026

- Pin Diagnostics 0.11.22, Save and Load 0.6.13 and Object Pooling 0.9.9 with the shared committed Unity metadata release check.

### 0.81.160 — 4 December 2026

- Pin Commandments Compatibility 0.16.4, the first package release to use the shared metadata action.

### 0.81.159 — 4 December 2026

- Add a reusable GitHub Actions step that applies the committed Unity metadata gate in a brick's existing release job.

### 0.81.158 — 4 December 2026

- Read both exact package declarations together during source validation. Use a fixed Git output format and accept UTF-8 declarations with a leading BOM. Standalone metadata validation requires a regular package manifest.

### 0.81.157 — 4 December 2026

- Catalogue Multiplayer 0.7.0 for average-only cooperative RTT reads.

### 0.81.156 — 4 December 2026

- Catalogue Diagnostics 0.11.21 for faster idle topic synchronization.

### 0.81.155 — 4 December 2026

- Catalogue Save and Load 0.6.12 for lower-allocation slot listings.

### 0.81.154 — 4 December 2026

- Catalogue Scene Loading 0.7.16 for lower-allocation settled scene requests.

### 0.81.153 — 4 December 2026

- Catalogue User Interface 0.15.10 for event-driven manual Settings controls.

### 0.81.152 — 4 December 2026

- Catalogue Object Pooling 0.9.8 for faster shrink selection.

### 0.81.151 — 4 December 2026

- Catalogue God 0.50.4 for lower-allocation settings reads.

### 0.81.150 — 4 December 2026

- Catalogue God 0.50.3 for stale registered-version diagnostics.

### 0.81.149 — 4 December 2026

- Catalogue GitFlow 0.14.10 for registered version parity.

### 0.81.148 — 4 December 2026

- Catalogue Audio 0.9.21 for lower-cost attachment maintenance and runtime version parity.

### 0.81.147 — 4 December 2026

- Catalogue Save and Load 0.6.11 for lower-allocation save overwrites.

### 0.81.146 — 4 December 2026

- Catalogue GitFlow 0.14.9 for lower-cost queue inspection.

### 0.81.145 — 4 December 2026

- Check the Multiplayer dependency declaration at its pinned Git source before catalogue publication.

### 0.81.144 — 4 December 2026

- Catalogue Multiplayer 0.6.6 with a matching install dependency declaration.

### 0.81.143 — 4 December 2026

- Catalogue Object Pooling 0.9.7 for lower-cost idle pool maintenance.

### 0.81.142 — 4 December 2026

- Catalogue User Interface 0.15.9 for lower-allocation settings notifications.

### 0.81.141 — 4 December 2026

- Catalogue God 0.50.2 for lower-allocation update controls.

### 0.81.140 — 4 December 2026

- Catalogue Scene Loading 0.7.15 for lower-allocation scene path validation.

### 0.81.139 — 4 December 2026

- Catalogue Save and Load 0.6.10 for lower-allocation slot inspection.

### 0.81.138 — 4 December 2026

- Catalogue Audio 0.9.20 for faster built-in spatial voice maintenance.

### 0.81.137 — 4 December 2026

- Catalogue GitFlow 0.14.8 for lower-allocation queue refreshes.

### 0.81.136 — 4 December 2026

- Catalogue Object Pooling 0.9.6 for fewer allocations during contact preparation.

### 0.81.135 — 4 December 2026

- Catalogue Diagnostics 0.11.20 for faster batched history writes.

### 0.81.134 — 4 December 2026

- Catalogue UI Foundations 0.15.8 for lower-allocation Settings filtering.

### 0.81.133 — 4 December 2026

- Catalogue Save and Load 0.6.9 for lower-cost cloud review and transfer.

### 0.81.132 — 3 December 2026

- Catalogue Scene Loading 0.7.14 for lower-cost transition admission.

### 0.81.131 — 3 December 2026

- Reduce the cost of checking GUIDs and folder markers in committed Unity metadata.

### 0.81.130 — 3 December 2026

- Reduce Commandments reader work by calculating preview counts without copying selected text and reusing the filtered text for full reads.

### 0.81.129 — 3 December 2026

- Catalogue God 0.50.1 for bounded Commandments byte verification.

### 0.81.128 — 3 December 2026

- Catalogue Audio 0.9.19 and its listener admission and clip preparation evidence.

### 0.81.127 — 3 December 2026

- Catalogue Object Pooling 0.9.5 for fewer allocations during cold prefab preparation.

### 0.81.126 — 3 December 2026

- Pin GitFlow 0.14.7 for accurate automatic repair authorization.

### 0.81.125 — 3 December 2026

- Pin GitFlow 0.14.6 for proportionate validation defaults for new Unity publishers.

### 0.81.124 — 3 December 2026

- Catalogue User Interface 0.15.7 for shared Settings snapshots during generated row creation and recycling.

### 0.81.123 — 3 December 2026

- Pin Save and Load 0.6.8 for lower-allocation version-one save headers and current nonvisual validation guidance.

### 0.81.122 — 3 December 2026

- Pin GitFlow 0.14.5 for faster publisher path checks and folder metadata planning.

### 0.81.121 — 3 December 2026

- Pin GitFlow 0.14.4 for faster publisher scans of prepared Unity dependencies outside Git.

### 0.81.120 — 3 December 2026

- Pin Compatibility 0.6.5 for faster host path screening during source preparation and compiler qualification.

### 0.81.119 — 3 December 2026

- Stage the baseline for static regression fixtures once per run, then copy the working files and independent Git metadata for each case.

### 0.81.118 — 3 December 2026

- Enumerate tracked and deleted worktree paths in one Git command while retaining exact inventory checks.

### 0.81.117 — 3 December 2026

- Reduce repeated work when validating documentation registry fields and controlled sections.

### 0.81.116 — 3 December 2026

- Reuse one validated registry during the documentation preview checks.
- Read filesystem attributes directly while retaining link and file-type checks.

### 0.81.115 — 3 December 2026

- Catalogue Audio 0.9.18 and its marked-session file preservation evidence.

### 0.81.114 — 3 December 2026

- Catalogue BigBang 0.9.7 and its direct file-preservation evidence.

### 0.81.113 — 3 December 2026

- Catalogue Automatic Git LFS 0.1.3 and its one-call repository admission evidence.

### 0.81.112 — 3 December 2026

- Catalogue Archangels 0.1.1 for coalesced Editor draft refresh and correct its owner usage links.

### 0.81.111 — 3 December 2026

- Catalogue Steam 0.6.5 for passive configuration review reuse.

### 0.81.110 — 3 December 2026

- Catalogue Compatibility 0.6.4 for compiler-path screening.

### 0.81.109 — 3 December 2026

- Catalogue GitFlow 0.14.3 for bounded queue inspection reads.

### 0.81.108 — 3 December 2026

- Catalogue Multiplayer 0.6.5 for reassembly expiry scan reduction.

### 0.81.107 — 3 December 2026

- Catalogue Save and Load 0.6.7 for temporary-file verification buffer reuse.

### 0.81.106 — 3 December 2026

- Catalogue User Interface 0.15.6 for scoped sprite refresh traversal.

### 0.81.105 — 3 December 2026

- Catalogue Diagnostics 0.11.19 for lower-allocation grouped history reads.

### 0.81.104 — 3 December 2026

- Catalogue Audio 0.9.17 for category-specific source gain updates.

### 0.81.103 — 3 December 2026

- Catalogue Settings 0.9.10 for efficient preset listing and XML decoding.

### 0.81.102 — 3 December 2026

- Catalogue Object Pooling 0.9.4 for live snapshot counts and idle-pool refresh.

### 0.81.101 — 3 December 2026

- Catalogue Scene Loading 0.7.13 for skipping inactive branches during required pool discovery.

### 0.81.100 — 3 December 2026

- Catalogue Save and Load 0.6.6 for indexed save participant matching.

### 0.81.99 — 3 December 2026

- Catalogue Diagnostics 0.11.18 for faster paused history reads.

### 0.81.98 — 3 December 2026

- Catalogue Audio 0.9.16 for indexed voice traversal.

### 0.81.97 — 3 December 2026

- Catalogue Object Pooling 0.9.3 for tracked healthy stock and settled slot reuse.

### 0.81.96 — 3 December 2026

- Catalogue User Interface 0.15.5 for shared Auto Settings Menu refreshes.

### 0.81.95 — 3 December 2026

- Catalogue Settings 0.9.9 for indexed input conflict validation.

### 0.81.94 — 3 December 2026

- Catalogue Scene Loading 0.7.12 for streaming temporary Play scene fingerprints.

### 0.81.93 — 3 December 2026

- Catalogue Save and Load 0.6.5 for reusing the read buffer during local slot listings.

### 0.81.92 — 3 December 2026

- Catalogue God 0.50.0 and Diagnostics 0.11.17 for allocation-free warmed topic synchronization.

### 0.81.91 — 3 December 2026

- Catalogue Audio 0.9.15 to reduce idle voice maintenance.

### 0.81.90 — 3 December 2026

- Catalogue Object Pooling 0.9.2 for skipping idle preparation scans.

### 0.81.89 — 3 December 2026

- Catalogue BigBang 0.9.6 for compilation journal persistence and installer documentation.

### 0.81.88 — 3 December 2026

- Catalogue Diagnostics 0.11.16 for fullscreen console geometry updates.

### 0.81.87 — 3 December 2026

- Catalogue Diagnostics 0.11.15 for reduced Windows sampling and disabled-overlay allocations.

### 0.81.86 — 3 December 2026

- Catalogue Settings 0.9.8 for the owned runtime observation timer.

### 0.81.85 — 3 December 2026

- Catalogue Save and Load 0.6.4 for its idle-only unscaled autosave timer.

### 0.81.84 — 3 December 2026

- Catalogue Steam 0.6.4 for event-driven overlay input and its God 0.49.0 dependency.

### 0.81.83 — 3 December 2026

- Catalogue User Interface 0.15.4 for event-driven host and Settings screen connections.

### 0.81.82 — 3 December 2026

- Catalogue Settings 0.9.7 for event-driven scene bindings and its God 0.49.0 dependency.

### 0.81.81 — 3 December 2026

- Catalogue Audio 0.9.14 for event-driven runtime preference bindings and its God 0.49.0 dependency.

### 0.81.80 — 3 December 2026

- Catalogue God 0.49.0 for scene-consumer registry lifecycle notifications.

### 0.81.79 — 3 December 2026

- Catalogue Scene Loading 0.7.11 for distinct measurements through the existing progress path.

### 0.81.78 — 3 December 2026

- Catalogue Save and Load 0.6.3 for lower save-encoding allocations with exact format compatibility.

### 0.81.77 — 3 December 2026

- Catalogue God 0.48.23 for lower Commandments archive and local foundation validation costs.

### 0.81.76 — 3 December 2026

- Catalogue God 0.48.22 and Settings 0.9.6 for shared authoring eligibility.

### 0.81.75 — 3 December 2026

- Catalogue God 0.48.21 for lower local foundation readiness costs.

### 0.81.74 — 3 December 2026

- Catalogue Settings 0.9.5 for lower idle feedback overhead and preserved eligibility.

### 0.81.73 — 3 December 2026

- Catalogue Audio 0.9.13 for lower idle refresh allocations and preserved defaults feedback.

### 0.81.72 — 3 December 2026

- Catalogue Object Pooling 0.9.1 for immediate visible-tab refresh and zero hidden-tab polling.

### 0.81.71 — 3 December 2026

- Catalogue Object Pooling 0.9.0 for typed bootstrap catalogue references and a single ownership snapshot per health check.

### 0.81.70 — 3 December 2026

- Catalogue Diagnostics 0.11.14 for ordinary bootstrap ownership, preserved foreground controls and measured refresh performance.

### 0.81.69 — 3 December 2026

- Catalogue nonvisual validation releases for Angels, Audio, Diagnostics, Multiplayer and Scene Loading.

### 0.81.68 — 3 December 2026

- Pin God 0.48.20 for lower-allocation bootstrap folder validation, complete audited XML summaries and nonvisual Editor checks.

### 0.81.67 — 3 December 2026

- Pin Angels 0.12.13 for lower-allocation folder validation and exact Windows worktree verification.
- Align full-folder setup with the verified schema-4 portable root route and keep support for the previous folder guidance.

### 0.81.66 — 3 December 2026

- Pin God 0.48.19 for lower-allocation Git discovery and strict packet length validation.
- Clarify schema-4 compatibility and portable root routing in the Commandments Companion Technique.

### 0.81.65 — 3 December 2026

- Pin Angels 0.12.12 to preserve native-rate audio frames and allocate the final WAV buffer directly.

### 0.81.64 — 3 December 2026

- Pin God 0.48.18 to preserve correct Build Profile scene lists and pending edits on Build Forge reruns.

### 0.81.63 — 3 December 2026

- Pin Angels 0.12.11 for exact historical guide migration and a lower-allocation portable route check.

### 0.81.62 — 3 December 2026

- Pin Diagnostics 0.11.12 for complete declaration documentation and verified Editor compatibility.

### 0.81.61 — 3 December 2026

- Pin God 0.48.17 for lower-allocation dashboard preparation and readable package statuses after incomplete queue records.

### 0.81.60 — 3 December 2026

- Pin Angels 0.12.10 for Windows FMOD attributes preservation and a lower-allocation rule check.

### 0.81.59 — 3 December 2026

- Pin God 0.48.16 for accurate Unity and third-party package prerequisites in the read-only project report.

### 0.81.58 — 3 December 2026

- Pin Angels 0.12.9 for local Git ignore authority, lower-allocation comparison, and preserved project files.

### 0.81.57 — 3 December 2026

- Pin God 0.48.15 for lower-allocation local brick menu discovery and improved source summaries.

### 0.81.56 — 3 December 2026

- Pin God 0.48.14 for reduced metadata decoding allocations.
- Pin Angels 0.12.8 for structured filename validation and reduced allocations.
- Record the Diagnostics cold IL2CPP gate and optimization-mode result.

### 0.81.55 — 3 December 2026

- Pin God 0.48.13 for direct dashboard status reads and documented package update and Commandments transport contracts.
- Pin Angels 0.12.7 for direct naming fingerprint formatting and documented naming evidence.

### 0.81.54 — 3 December 2026

- Pin God 0.48.11 for Commandments source identity and bounded size checking.

### 0.81.53 — 3 December 2026

- Pin God 0.48.10 for explicit package and Commandments update adoption.

### 0.81.52 — 30 November 2026

- Pin God 0.48.9 and link strict Commandments JSON validation and allocation evidence.

### 0.81.51 — 30 November 2026

- Pin Angels 0.12.6 and link bounded primary design-context rechecks and allocation evidence.

### 0.81.50 — 30 November 2026

- Pin God 0.48.8 and link bounded local Commandments read qualification.

### 0.81.49 — 30 November 2026

- Pin Angels 0.12.5 and link the guidance fingerprint allocation and consent-drift evidence.

### 0.81.48 — 30 November 2026

- Pin God 0.48.7 and link Asset Store timeout and local refresh qualification.

### 0.81.47 — 30 November 2026

- Pin Multiplayer 0.6.3 and link Editor admission performance and Unity qualification.

### 0.81.46 — 30 November 2026

- Pin Angels 0.12.4 and link explicit current-assets scan performance and Unity qualification.

### 0.81.45 — 30 November 2026

- Pin Steam 0.6.3 and link passive prerequisite performance and Unity qualification.

### 0.81.44 — 30 November 2026

- Pin BigBang 0.9.5 and link installer step status performance and independent Editor qualification.

### 0.81.43 — 30 November 2026

- Pin User Interface 0.15.3 and link Settings conflict review performance and Editor qualification.

### 0.81.42 — 30 November 2026

- Pin Audio 0.9.11 and link spatial listener performance and Unity qualification.

### 0.81.41 — 30 November 2026

- Pin Scene Loading 0.7.9 and link Editor validation performance and Unity qualification.

### 0.81.40 — 30 November 2026

- Pin Settings 0.9.4 and link provider review performance and Unity qualification.

### 0.81.39 — 29 November 2026

- Pin Object Pooling 0.8.9 and link shared navigation summaries and Unity qualification.

### 0.81.38 — 29 November 2026

- Pin Save and Load 0.6.2 and link coalesced profile validation and Unity qualification.

### 0.81.37 — 29 November 2026

- Pin Commandments Compatibility 0.16.3 and link Unity forwarding, allocation and documentation evidence.

### 0.81.36 — 29 November 2026

- Pin BigBang 0.9.4 and link prerequisite inventory and Unity qualification.

### 0.81.35 — 29 November 2026

- Pin Angels 0.12.3 and link cross-batch collision, import performance and Unity qualification.

### 0.81.34 — 29 November 2026

- Pin God 0.48.6 and link the queued dashboard prerequisite and Unity qualification.

### 0.81.33 — 29 November 2026

- Pin God 0.48.5 and link the dashboard compatibility and catalogue search qualification.

### 0.81.32 — 29 November 2026

- Pin God 0.48.4 and link the dashboard dependency notice benchmark and Unity checks.

### 0.81.31 — 29 November 2026

- Pin Multiplayer 0.6.2 and link the calibrated RTT profiler and protocol verification.

### 0.81.30 — 29 November 2026

- Pin GitFlow 0.14.2 to its verified Git release and link its Unity compiler and disposable queue evidence.

### 0.81.29 — 29 November 2026

- Pin the Git-qualified BigBang 0.9.3 release and align Forge Setup and Steam validation wording with the nonvisual policy.

### 0.81.28 — 29 November 2026

- Pin God 0.48.3 to its verified Git release and link the Build Forge polling and compiler evidence.

### 0.81.27 — 29 November 2026

- Correct Multiplayer setup availability and keep local Tugboat and native Steam verification distinct.

### 0.81.26 — 29 November 2026

- Pin Multiplayer 0.6.1 to its verified Git release and link the current latency and integration evidence.

### 0.81.25 — 29 November 2026

- Pin Audio 0.9.10, User Interface 0.15.2, Object Pooling 0.8.8 and Automatic Git LFS 0.1.2 to their verified Git releases and update the owner validation links.

### 0.81.24 — 29 November 2026

- Pin Settings 0.9.3 and Scene Loading 0.7.8 and link their Git-resolved Unity and performance evidence.

### 0.81.23 — 29 November 2026

- Pin Save and Load 0.6.1 and link local decode profiling, runtime summaries and Git-resolved Unity validation.

### 0.81.22 — 29 November 2026

- Pin Angels 0.12.2 and link Git-resolved Unity validation for portable guides and reviewed asset moves.

### 0.81.21 — 29 November 2026

- Pin Diagnostics 0.11.10 and link Git-resolved Unity checks and the versioned host repair.

### 0.81.20 — 29 November 2026

- Pin the passive Commandments adapter 0.16.2 and link Git-resolved validation with and without God.

### 0.81.19 — 29 November 2026

- Pin Steam 0.6.2 and link callback-wait profiling, runtime summaries and Git-resolved Unity validation.

### 0.81.18 — 29 November 2026

- Pin Scene Loading 0.7.7 and link runtime summary coverage, scene-readiness profiling and Unity validation.

### 0.81.17 — 29 November 2026

- Pin Audio 0.9.9 and link Runtime summary coverage, sound validation timings, Unity compilation and Windows Mono checks.

### 0.81.16 — 29 November 2026

- Pin Diagnostics 0.11.9 and link runtime summary coverage, history paging benchmarks and current Unity evidence.

### 0.81.15 — 29 November 2026

- Pin Settings 0.9.2 and link its runtime summary audit, snapshot benchmark and Unity validation.

### 0.81.14 — 29 November 2026

- Pin User Interface 0.15.1 and link its runtime summary audit, appearance benchmark and Unity validation.

### 0.81.13 — 29 November 2026

- Pin Object Pooling 0.8.7 and link the runtime summary audit, activation benchmark and Unity validation.

### 0.81.12 — 29 November 2026

- Pin God 0.48.2 and link its runtime summary audit and measured settings merge results.

### 0.81.11 — 29 November 2026

- Pin God 0.48.1 and link its settings persistence Help and compiler evidence.

### 0.81.10 — 29 November 2026

- Reuse PowerShell for the trusted static validator and speed up disposable Git fixture copies. Keep fixture-owned tool invocations in their separate processes.

### 0.81.9 — 29 November 2026

- Read each pinned operation source file once per package and check every declared symbol against it.

### 0.81.8 — 29 November 2026

- Validate each pinned manifest's Unity minimum and the matching catalogue series before publishing the catalogue.

### 0.81.7 — 29 November 2026

- Pin GitFlow 0.14.1 and record the reduced submission reads and separate post-push verification.

### 0.81.6 — 29 November 2026

- Pin Compatibility 0.6.3. An automatic scan reuses its selected profiles and still rechecks native state before adoption.
- Record the paired Editor timing and the zero-diagnostic Unity 6000.6.10f1 compiler closure.

### 0.81.5 — 29 November 2026

- Pin Compatibility 0.6.2. The Editor keeps completed preparation results while Unity is busy.
- Record the lifecycle comparison and zero diagnostics across the four isolated Unity 6000.6.10f1 assemblies.

### 0.81.4 — 29 November 2026

- Pin GitFlow 0.14.0 with support for locally prepared Unity dependencies in the publisher.

### 0.81.3 — 29 November 2026

- Pin Compatibility 0.6.1 with the reviewed Unity Version Control, Unity Pipeline and uGUI/TextMeshPro Editor repair profiles.
- Record exact native package admission and zero diagnostics across all 115 assemblies of the isolated Windows Unity game snapshot.

### 0.81.2 — 29 November 2026

- Pin Compatibility 0.6.0 with reviewed Unity 6000.6.10f1 admission and exact Input System 1.20.3-geurts.1 preparation.
- Record the owner's native local adoption, cold rebuild and strict compiler results. Consumer updates remain explicit.

### 0.81.1 — 18 November 2026

- Select GitFlow 0.13.2, which verifies eligible scene-reference merges through the configured Unity Editor. Publication and consumer adoption remain separate.

### 0.81.0 — 15 November 2026

- Make committing saved scoped local changes before queue submission the default contributor workflow; preserve unrelated work and exact-source retries.
- Select published GitFlow 0.13.1 and its source-matched default-commit, preservation and native compiler evidence.

### 0.80.3 — 15 November 2026

- Select published GitFlow 0.12.0 ownership verification recovery and source-matched usage/evidence.
- Preserve shared lease/validation policy, original repair deadlines and explicit consumer adoption.

### 0.80.2 — 15 November 2026

- Select published GitFlow 0.11.0 ownership verification recovery and source-matched usage/evidence.
- Preserve shared lease/validation policy, original repair deadlines and explicit consumer adoption.

### 0.80.1 — 14 November 2026

- Select published GitFlow 0.10.0 native folder metadata recovery and source-matched usage/evidence.
- Preserve shared policies, zero-warning checks, original repair deadlines and explicit consumer adoption.

### 0.80.0 — 14 November 2026

- Define complete non-imported documentation-only queue applicability, truthful portable evidence and native version-only verification.
- Retain zero-warning gates for code, mixed, imported, repaired and unknown inputs, and preserve required documentation checks.
- Preserve the published GitFlow 0.9.0 catalogue pin and preceding God 0.48.0 background-update guidance.

### 0.79.1 — 14 November 2026

- Select published GitFlow 0.9.0 and its source-matched usage/evidence for explicitly authorized documentation-only queue processing.
- Preserve current shared policy and God 0.48.0 pins; the separately reviewed generic applicability amendment remains independent.

### 0.79.0

- Authorize current explicit AI requests for background updates of all installed bricks through God's shared API and reload-safe native queue. Keep source/dependency/warning guards, truthful operation status and separate managed-content confirmation.

### 0.79.0 — 13 November 2026

- Select released God 0.47.5: Install All and Update All filter eligible targets before Multiplayer dependency review; unchanged and unavailable cards no longer cause a false stale-review refusal.
- Synchronize Usage Guide 1.15.1, exact source/evidence links and release metadata. Consumer updates stay explicit.

### 0.78.0 — 13 November 2026

- Pin published GitFlow 0.8.1 and Compatibility 0.5.0 compiler-verification performance updates.
- Record bounded complete qualification, native original batch verification and the matched zero-diagnostic timing sample; preserve all existing zero-warning, ownership and manual-update rules.

### 0.77.0 — 13 November 2026

- Specify exact-owner reconciliation for completed rejected heartbeat-only pushes; retain delivery/timeout/unknown-owner fencing and the old deadline.
- Require durable parent-owned native session originals when child cancellation bypasses cleanup.
- Pin published GitFlow 0.8.0 with explicit stopped-owner reasoning/session configuration and measured review-latency evidence. Preserve the 0.76.0 Multiplayer/Compatibility catalogue upgrades and all other pins.

### 0.76.0 — 13 November 2026

- Publish one standalone FishNet Multiplayer brick combining general bounded messaging and Steam transport with small-party admission, spawning, predicted movement, controls and observations.
- Point the Catalogue and usage guide to its exact new repository release; retire the separate Multiplayer Prayers candidate and monorepo authoring location.
- Publish Compatibility 0.4.2 with reviewed Core Input System field preservation and native/host preparation parity; update its exact Catalogue source.
- Synchronize Usage Guide 1.13.0 and Brick Contract 1.30.1 with released Multiplayer availability.
- Keep explicit consumer adoption and native Steam/device acceptance separate from source publication.

### 0.75.2 — 13 November 2026

- Pin published GitFlow 0.7.2 and its repair throughput/phase-timing evidence.
- Record parallel complete-file validation/capture, focused model work and prompt native-access failure reporting, with unchanged configured model, original budget and independent acceptance. No consumer documentation update or unrelated package change.

### 0.75.1 — 13 November 2026

- Pin published GitFlow 0.7.1 and its source-bound preflight/recovery guide.
- Record private-index formatting checks before candidate mutation, retry diagnostics within the original budget, and native Unity overlay payload preservation. Shared repair policy, independent checks, schemas, other brick pins and installed documentation remain unchanged.

### 0.75.0

- Pin published GitFlow 0.7.0 and its project-wide repair, real tool/review smoke evidence and unchanged independent acceptance boundaries.
- Permit explicitly authorized project-wide, disk-backed queue repair with independent artifact review, no arbitrary repair size/edit-count ceilings, and preserved original budgets, validation and publisher ownership.

### 0.74.9

- Catalogue published God 0.47.4: verify approved Multiplayer dependency tags through noninteractive Git when GitHub API access is limited. Latest upstream availability stays unknown; exact-source, cancellation and explicit-install review guards remain. Twenty-two focused checks pass; one unchanged fixture-specific case is skipped. Final 112-assembly compiler closure has zero default-policy diagnostics. Consumer adoption remains explicit.

### 0.74.8

- Catalogue GitFlow 0.6.1 explicit stopped-owner conflict-file repair scope and native Unity payload preservation. Preserve required gates, original repair clocks and manual consumer updates.

### 0.74.7

- Catalogue UI Foundations 0.15.0 shared Inspector-authored Sprite skin for button states, panels/frames and native scrollbar artwork. Synchronize the usage guide with typed assignments, fallbacks, ownership and focused nonvisual evidence. No consumer installation.

### 0.74.6

- Catalogue published God 0.47.3 shared Editor UI caching and bounded embedded repainting, Audio 0.9.8 change-driven navigation summaries, and Object Pooling 0.8.6 cached browser inventory. Review covers all 17 owners at their recorded revisions. Ten focused nonvisual checks pass; the recorded 111-assembly test graph has zero default-policy diagnostics. Preserve concurrent GitFlow 0.5.4 and its independent evidence. Consumer updates remain explicit.

### 0.74.5

- Catalogue GitFlow 0.5.4 with explicit preserved publisher deployment, native-helper lifetime, package-cache removal recovery and same-PID CLI startup. Include complete native failure diagnostics for guarded repair. Retain manual package Update and stopped-owner adoption.

### 0.74.4

- Catalogue immutable GitFlow 0.5.3 with labelled read-only queue fields, grouped source/dependency/validation details and retained nested expansion. Preserve private HTTPS access, larger repair context and manual consumer updates. Record the focused native and zero-diagnostic compiler evidence. Other brick pins and contracts remain unchanged.

### 0.74.2

- Catalogue released GitFlow 0.5.1 and its saved-credential private HTTPS queue viewing. Record focused native/host acceptance and retain manual consumer installation. Also catalogue Compatibility 0.4.1 for the qualified Unity Pipeline Player-only declaration repair. Other brick pins and contracts remain unchanged.

### 0.74.1

- Catalogue God 0.47.2, Multiplayer 0.5.0 and Compatibility 0.4.0 for reviewed dependency installation with the newest verified compatible stable SDK sources. Preserve the published schema-4 root-onboarding and Angels updates. Consumer updates remain explicit.

### 0.74.0

- Include the portable root AGENTS.md route in the schema-4 confirmed Commandments installation and Update; retain project instructions outside the block and start at the normal installed AGENTS.md authority. Older schema-3 consumers reject the expanded contract before mutation.

### 0.73.3

- Publish the immutable GitFlow 0.5.0 catalogue pin and usage guidance for automatic publisher setup and the full Queue Panel.
- Retain scoped nonvisual acceptance and the user's visual-check waiver. Consumer updates remain manual; unrelated pins, schemas and tool versions stay unchanged.

### 0.73.2

- Publish Angels 0.12.0 catalogue and usage evidence for multi-file Markdown selection in Game design context, retaining explicit batch import, primary selection and overwrite review.
- Consumer package updates remain separate explicit actions.

### 0.73.1

- Publish Settings 0.9.1 and UI Foundations 0.14.1 catalogue pins and mapping guidance: additional independent controls, complete collision validation and stacked editable conflict dialogs.
- Existing consumer updates remain explicit; no live game installation is included.


### 0.73.0

- Remove content-hash gates for Compatibility source/preparation, release evidence and software/archive downloads. Retain identity/version/Git selection, bounded patch contexts, safe paths, file observations and actual zero-warning/functional acceptance. - 11 November 2026

- Allows exact reviewed URP/Core and required Shader Graph repairs through Compatibility with retained originals, unchanged GUIDs and the complete zero-warning/native acceptance gates.

- Separates native Steam/account/device acceptance from Multiplayer implementation and catalogue publication. Unperformed checks stay explicitly unverified; other validation gates remain mandatory.
- Publishes the exact-source Multiplayer catalogue entry and owner usage route after implementation qualification.

### 0.72.2

- Pin released Settings 0.8.0 and document automatic Unity setup, explicit UI ownership, source-repair qualification and nonvisual evidence limits.


### 0.72.1 - 11 November 2026

- Pin the published optional cloud-saving cohort: Save and Load 0.6.0, Steam 0.6.0 and God 0.45.0 at their verified immutable source commits.
- Route account/copy review, guarded transfer and protected local import to Save and Load; Steam supplies account-pinned bytes through God. Local saving works without Steam.
- Record focused passing checks and the explicit user authorization to publish without real Steam-server/second-device checks. No visual checks or live consumer/account changes.
- Preserve the merged minimal-testing/no-visual/drag-and-drop policy, its scoped CI and every unrelated brick pin. No tool or regression-script changes.

### 0.72.0 - 11 November 2026

- Make minimal, proportionate nonvisual validation the shared default for every Forge project's technical design and work; remove automatic multi-Editor/full-suite and visual acceptance requirements.
- Require actual typed serialized drag-and-drop asset references on ScriptableObjects/components instead of path strings; preserve legitimate I/O and necessary content-delivery boundaries.
- Scope CI, including verified release-tag ranges, to known content changes while retaining complete static checks on both PowerShell hosts and fail-closed full regressions for shared tooling/policy or unknown inputs.
- Reuse successful registry structural validation only for identical authority text, with fresh safe-path checks and independent returned objects; remove duplicate positive static text validation and implementation-mirroring check-name inventories.
- Preserve existing catalogue pins, immutable payloads, account/data/consent checks and manual consumer adoption.

### 0.71.2 - 11 November 2026

- Publish the GitFlow 0.3.0 catalogue pin and current owning usage/evidence links after its immutable release. Synchronize God minimum and Python prerequisites; preserve manual consumer updates.
- Record the release-specific user removal of visual acceptance as a requirement without changing generic appearance standards. Compiler and functional evidence remain required and source-bound.
- Preserve the concurrent published 0.71.1 Diagnostics/Angels updates and all unrelated brick pins, schemas, frozen payloads and projects.

### 0.71.1 - 11 November 2026

- Pin published Angels 0.11.2 and Diagnostics 0.11.8 confirmation-focus fixes.
- Record nine native checks in both supported validation Editors, zero focus/compiler diagnostics, and the exact unchanged-runtime evidence reuse boundary.
- Preserve independent confirmations, current explicit updates, existing dependencies and frozen installer payloads.

### 0.71.0 - 11 November 2026

- Require Unity-generated committed metadata for all existing and future UPM bricks, with a reusable candidate release gate and automatic checks for every released Catalogue entry.
- Reject missing file/folder sidecars, invalid/duplicate GUIDs and mismatched/orphan metadata; preserve Unity-ignored paths, existing identities and explicit consumer updates.
- Pin compatibility adapter 0.16.1 with its missing instruction sidecar; all sixteen released packages now pass the committed-tree metadata check.
- Extend isolated Git regressions for metadata failures and exact candidate/prefix behavior. No Unity implementation or consumer installation changes.

### 0.70.2 - 11 November 2026

- Pin eleven package patch releases that include Unity-generated instruction metadata and reject absent/invalid sidecars at release validation.
- Record bounded immutable Git import checks, fresh C# compilation and unchanged-behavior evidence reuse; preserve explicit consumer updates and existing native/player limits.

### 0.70.1 — 11 November 2026

- Publish Automatic Git LFS through the Catalogue with its standalone Git source, current God prerequisite and source-matched usage evidence. Consumer installation remains explicit.

### 0.70.0 â€” 10 November 2026

- Pin published Compatibility 0.2.0 and its exact owning source/evidence. Authorize bounded automatic local Compatibility repairs on Unity startup and package changes, with exact admission, private originals, native project-relative package adoption, status, pause and interrupted-operation guards.
- Preserve manual Forge release/content updates, official Unity rendering packages, independent first-load bootstrap limits and full compilation/runtime verification boundaries.

### 0.69.0 - 10 November 2026

- Restrict Forge support to URP. HDRP remains deferred until explicit adoption and support work; Built-in is unsupported. This pre-1.0 support-scope change advances the minor version.
- Require official Unity URP and shared Render Pipelines Core releases; exclude custom compatibility forks and patched copies without weakening the zero-warning gate.
- Route pipeline and provenance work to the Unity owner. Documentation publication does not install/update consumers, migrate settings or certify runtime enforcement.

### 0.68.2 - 10 November 2026

- Pin the repaired God 0.44.3 release: independent Compatibility catalogue admission, separate catalogue/selected/bulk checks, bounded cancellation and rejection of stale late results.
- Synchronize pinned usage evidence and documentation metadata; existing update confirmations and consumer installation remain explicit.

### 0.68.1 - 10 November 2026

- Publish God 0.44.2 in the source catalogue at its existing immutable release commit, together with required Compatibility 0.1.1 and the exact dependency minimum.
- Synchronize pinned usage evidence and package metadata. No package implementation, update consent or consumer installation changes.

### 0.68.0 â€” 9 November 2026

- Consolidated session, version, task routing, applicability and conflict rules in AGENTS.md; specialists stay separate. Legacy entry/manifest filenames are compatibility redirects only.
- Updated current routes, local reader, validation and regression checks; schema-3 target/confirmation boundaries and historical Codex payloads and standalone artifacts remain intact; new explicit guide installations route directly to AGENTS.md. God/Angels consumer adoption must be verified before compatible publication.

### 0.67.5 â€” 7 November 2026

- Publish Diagnostics native PanelRenderer foreground coverage and exact release evidence, retaining legacy UI Document and canvas behavior.

### 0.67.4 â€” 7 November 2026

- Require the open bootstrap Diagnostics console to remain above game screen UI, including later-created canvases and UI Toolkit panels, with temporary ordering restored on close or stop.
- Advance the Diagnostics catalogue/usage evidence to the foreground release and its explicit Geurts-maintained QC Unity 6.6 compatibility repair. Source publication and consumer adoption remain separate.

### 0.67.3 â€” 6 November 2026

- Pin published Scene Loading 0.7.5 and its source-matched owner/native and unfiltered compilation evidence; record caller-owned runtime-scene preservation and explicit caller cleanup during authored content replacement. Multiplayer remains planned and unavailable.
- Synchronize documentation package metadata and exact-version checks; retain unchanged technique and schema versions, other brick pins, frozen installer payloads and explicit consumer-update boundaries.

### 0.67.2 â€” 4 November 2026

- Pin the validated God 0.43.0 and Steam 0.4.0 source releases and describe shared native lifetime ownership.
- Record managed and local-socket acceptance separately from unverified native Steam, overlay and distribution. Multiplayer remains a planned catalogue entry; its implementation candidate is not advertised as a released install.
- Preserve all subject rules, schema identities, frozen installer payloads and consumer update/confirmation boundaries.

### 0.67.1 - 3 November 2026

- Pin Angels 0.10.1 with the older-Codex connection fix and source-matched Unity evidence. Its licensed Quantum Console dependency uses the separately published private Unity 6.6 repair; vendor source is not included in Forge releases. Consumer updates remain explicit.

### 0.67.0 - 3 November 2026

- Extract the exact 87-file inventory and all 34 controlled sections into one manifest-owned JSON registry; add the registry and optional evidence records to complete package membership. Preserve task-owner selection, reading order, conditions, consent and payloads.
- Compact the mandatory entry chain and expose targeted document/version/role and when-required metadata in the existing read-only reader. Retain complete reads, required/unmapped sections, original boundaries and both PowerShell hosts; reject missing/unsafe/ambiguous data without legacy fallback.
- Synchronize package metadata and source checks; migrate existing audience regressions and add bounded format-failure cases. Reading measurements and obligation/consumer evidence are in History/ReadingEfficiency-0.67.0.md and its JSON companion.
- Pin published registry-compatible God 0.42.0 and Angels 0.10.0 and refresh their Usage Guide evidence. Owner acceptance used the recorded private Quantum Console validation profile; supported-stock compatibility is not claimed. Schema-3 completeness includes the registry; target/confirmation semantics and immutable installer payloads remain unchanged. Consumer adoption remains explicit.

### 0.65.2 â€” 3 November 2026

- Pins Angels 0.9.8 with streamed complete-file hashing for naming and move review, removing the artificial 64 MiB source rejection while retaining full source/meta drift checks and bounded AI evidence.
- Synchronizes the owning usage/evidence links and package metadata. Consumer adoption remains a separate explicit Update action.

### 0.65.0 â€” 30 October 2026

- Require Steam networking inside the Multiplayer kit using FishNet, FishySteamworks and Steamworks.NET. Keep Client-Host authority, latency-first priorities, local Tugboat testing and separate real Steam acceptance.
- Add an explicitly planned/unavailable Multiplayer catalogue entry and selective usage section, with no installation source or invented API. Preserve the existing Steam brick and every released package pin; clarify its separate platform-service/release-preparation role.
- Align shared dependency, integration and setup rules with built-in Multiplayer ownership. Require one native session for standalone/combined use and record the outstanding Multiplayer implementation, compatible dependency profile and Steam/God cooperation checks.
- Verify transport selection against primary official references; synchronize versions and add bounded semantic regressions for optional-kit drift, false availability and duplicate native ownership. Documentation validation does not certify runtime or consumer adoption.

### 0.64.1 â€” 30 October 2026

- Make Steam games built with Unity for Windows x64 PCs the primary documentation target in the manifest's applicability rules. Route the AI entry, Technical and Steam owners and this index to that single authority.
- Preserve StandardsOnly, explicit project exceptions, the Unity minimum, default-off native Steam development, game-design ownership and installation consent. This scope clarification changes no package implementation, published brick pin or consumer project.
- Reuse the Steam target regression against the authoritative manifest; retain source/version/size guidance, frozen payloads and historical evidence.

### 0.64.0 â€” 30 October 2026

- Supersede saved-consent automatic package/content updates with a current explicit Update action and owning confirmation for every update. Preserve exact mutation targets and separate AGENTS.md installation.
- Retain existing read-only check/catalogue-refresh triggers, source publication and the background game-change integration queue. Keep legacy settings compatible without treating them as mutation authority.
- Record the God APIs, handlers, settings and acceptance work required for implementation adoption. Preserve v0.63.0 and all historical evidence; installed behavior requires its own released implementation and consumer update.
- Advance the passive compatibility adapter to published 0.16.0 with verified source/evidence hashes; retain the published God pin while its 0.40.0 candidate remains blocked and unpublished.
- Reconcile published 0.63.2, preserving Response Control 1.2.0 and consolidated subject-owner links. Route manual-only updates through their current owner sections, supersede the old response-selection audit and retain all owner acceptance/publication holds.
- Identify documentation source/version/revision and honest publication/freshness state at entry. Require separately labelled pre-download transfer and extracted-size evidence for the exact candidate; preserve confirmation, schema, targets and offline startup. God display implementation remains pending.

### 0.63.2 â€” 30 October 2026

- Replace repeated queue and content-lifecycle summaries in the entry guide with direct, conditional pointers to Automation and the Commandments Companion owner. Keep the local-read, no-write and project-design boundaries explicit.
- Route the Technical core's standards-only dependency explanation to the existing Standards-Only owner. Route copied brick usability, Codex compatibility and content-action rules to their existing Technical, Documentation Maintenance and Companion owners.
- Clarify that full normative rules stay in their selected subject owner, with precise consumer pointers. Preserve concise routing and permission boundaries, exact schemas and payloads, self-contained templates, executable installation steps and historical records.
- Validate all eleven consolidated owner links and their target sections, with two bounded negative regressions for a missing route and a missing owner section. No dependency/profile policy, implementation, installer payload or brick release pin changes.

### 0.63.1 â€” 30 October 2026

- Select chat Response Control 1.2.0 for all Unity game-development work, including design, C# coding, debugging, Editor tools and related technical work. Keep unrelated topics outside scope.
- Align scope rejection, mixed requests, `!s`, clarification and project awareness. Preserve manifest-selected technical ownership, project design-fact safeguards and downloadable-file reference requirements.
- Require concise everyday language in text and voice replies, explain unfamiliar technical terms when needed and break complex instructions into simple steps. Preserve necessary precision and AI-readable technical documentation requirements.
- Use full words and avoid abbreviations in all replies, including headings and `!s`; replace the abbreviated summary heading with Summary. Preserve exact technical identifiers.
- Synchronize the package registry, metadata, tool version guards and validation expectations. AI-only documentation policy, schemas, frozen payloads and brick release pins remain unchanged; no brick implementation or consumer update is required by this chat-policy change.

### 0.63.0 â€” 29 October 2026

- Make active documentation exclusively for AI agents, with efficiency first and Game Forge integration primary. Preserve runtime technical priorities and archive the former overview as history.
- Select cross-repository documentation maintenance for every approved Game Forge change, including BigBang. Require synchronized per-brick usage contracts and truthful owner/evidence reporting.
- Add selective usage guidance for all 13 released catalogue entries, grounded in exact package/capability/provider/recipe sources. Correct Angels' missing Quantum Console requirement; preserve every release pin.
- Distinguish the God-owned service, passive adapter, existing offline preservation installer and unimplemented standalone replacement requirement. Retain schema 3.0.0, the folder plus three-file target set, separate Codex guides and all data-loss/GDD boundaries.
- Permit abbreviations only in leading uppercase asset/scene type prefixes for new governed names; use full words in commands, code symbols, identifiers and new folders. Preserve fixed contracts and report existing abbreviated command names as owner compliance gaps. Clarify that compatibility warnings cannot override hard update guards.
- Update source validation and bounded negative regressions. No owning brick source, installer implementation, installed consumer or published release is changed by this documentation work. The chat-only version 1.1 guide remains unchanged; its off-topic rejection still differs from the broader session instructions and needs a separate response-policy update.
<!-- GEURTS-SECTION:END -->
