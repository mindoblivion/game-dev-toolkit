# Portfolio tool rollout and CI triage — 2026-12-19

## Tool rollout

The ten tools were rechecked against their upstream README installation guidance. A blanket Skills CLI command is not sufficient for all tools: REA, Graphify, Impeccable, Taste and Scrapling have additional or host-specific setup requirements.

- [x] Add bootstrap script for portable skills, Impeccable and Graphify.
- [x] Document optional interactive REA setup and optional Scrapling parser installation.
- [x] Document Taste host-specific Playwright MCP setup separately.
- [ ] Run bootstrap in the actual developer workspace; GitHub file APIs cannot do this.
- [ ] Confirm selected agent host and validate each integration there.
- [ ] Pin compatible versions after validation.

## Repository evidence

The accessible account currently exposes eight game repositories, plus toolkit and support/asset repositories. Project-specific AGENTS.md guidance has been merged into all eight game repositories. Those merges were documentation-only and did not change runtime code.

Latest observed Actions state during this audit:

| Repository | Latest observed run | Result / interpretation |
|---|---|---|
| Eldmere | [50479229254](https://github.com/mindoblivion/eldmere-rpg/actions/runs/50479229254) | In progress on main after toolkit documentation merge; not a completed result |
| Sand & Steel | [50479234159](https://github.com/mindoblivion/Sand-and-Steel/actions/runs/50479234159) | In progress on main; prior main quality and environment gates passed Dec 18 |
| Scrap Yard Simulator | [50461623723](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50461623723) | Android release build succeeded; companion CI [50461623642](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50461623642) succeeded |
| ScrapRush | [50397011480](https://github.com/mindoblivion/ScrapRush/actions/runs/50397011480) | Failed job; previous board records repeated runner-start failures with zero steps and unavailable logs. Do not call this a source failure without executable job evidence |
| Hero Trials | [50297297128](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor/actions/runs/50297297128) | Failed job on stacked recovery PR #12; logs unavailable through current connector. Main remains recovery documentation, not complete playable Android source |
| USA Commander | [50479256821](https://github.com/mindoblivion/USA-Commander/actions/runs/50479256821) | In progress on main after toolkit documentation merge; prior main CI passed Dec 18 |
| Bloomline | [50294664583](https://github.com/mindoblivion/Bloomline/actions/runs/50294664583) | Failed job on PR #5. Previous board records runner-start failures with zero steps and unavailable logs. Do not infer a Kotlin defect from job status alone |
| Frequency Z3R0 | No Actions runs returned | No CI evidence surfaced; this is not a pass |

## Immediate next actions

1. Restore/diagnose runner execution for ScrapRush, Bloomline and Hero Trials before merging their stacked code PRs.
2. Preserve Scrap Yard Simulator's green main CI/release baseline and continue physical-device / Play Console gates separately.
3. Reconcile Eldmere's missing original 138-WebP user-created asset archive before closing asset integration.
4. Reconcile Hero Trials' latest Base44 source with GitHub recovery branch; keep original Base44 app as fallback until source and offline vertical slice are validated.
5. Audit Frequency Z3R0 clean-clone CI, typecheck backlog, external asset localization and offline behavior.
6. Start scoped, evidence-backed improvements; do not add dependencies merely to use a tool.

## Limits

- Workflow logs for several failed jobs were not retrievable through the connected GitHub integration. The run result alone cannot establish the failing step or source root cause.
- No CI reruns were triggered, to avoid consuming limited Actions capacity.
- No local developer workstation or coding-agent host is exposed to the GitHub connector. The bootstrap script is prepared but has not been executed.
- No physical Android device or Play Console was accessed.


### Follow-up finding — Scrap Yard Android dependency caching

The failed Android job from Scrap Yard Simulator PR #120 was inspected directly. Its web job passed. The Android job failed because Maven Central returned HTTP 429 for Robolectric artifact `org.robolectric:nativeruntime-dist-compat:1.0.20` on all three attempts; the existing retry script was already active. This establishes dependency throttling as the observed failure, not a Kotlin source error.

- [x] Opened [Scrap Yard Simulator PR #131](https://github.com/mindoblivion/ScrapYard-Simulator/pull/131) to add the official Gradle setup action and dependency caching to Android CI.
- [ ] Await PR #131's queued CI run [50479621041](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50479621041).
- [ ] Merge only after the cache setup is validated and the workflow checks pass.


### Verified CI improvements merged

- **Eldmere:** PR #19 merged; post-merge main CI [50479549363](https://github.com/mindoblivion/eldmere-rpg/actions/runs/50479549363) passed. The separate Gradle dependency submission also passed [50479548711](https://github.com/mindoblivion/eldmere-rpg/actions/runs/50479548711); one additional run was still in progress at observation time.
- **Scrap Yard Simulator:** PR #131 merged after both web and Android compile/unit-test jobs passed in [50479621041](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50479621041). A post-merge main CI run [50479783000](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50479783000) was queued at observation time.
- **Frequency Z3R0:** PR #3 merged after the expanded quality gate passed [50479691446](https://github.com/mindoblivion/Frequency-Z3R0/actions/runs/50479691446), including npm ci, both smoke tests via npm test, lint, production build and npm audit. A post-merge main run [50479787269](https://github.com/mindoblivion/Frequency-Z3R0/actions/runs/50479787269) was queued at observation time.
- **Sand & Steel:** toolkit integration main/environment checks passed [50479234159](https://github.com/mindoblivion/Sand-and-Steel/actions/runs/50479234159).
- **USA Commander:** toolkit integration main CI passed [50479256821](https://github.com/mindoblivion/USA-Commander/actions/runs/50479256821).

The above merges do not close physical-device or Play Console acceptance tasks. Frequency Z3R0 now has automated source-change CI, but its documented typecheck backlog and Android packaging remain separate.


### Follow-up repository sweep — 2026-12-19

A fresh open-PR inventory and targeted workflow inspection was completed without triggering new Actions runs.

- **Scrap Yard Simulator:** the latest inspected CI run [50479621041](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50479621041) is now complete and green: Android Kotlin compile, Android JVM unit tests, web tests, listing/privacy checks and production build all passed. PR #120 remains open/draft and is not mergeable in the current GitHub snapshot; do not merge based only on this run. The dependency-cache fix in PR #131 is already merged.
- **Eldmere:** PR #17 remains draft and blocked because its own checklist says the creator's 138-WebP sprite archive is not in the repository. The code can fall back to emoji, but asset-file verification is explicitly skipped until the archive is imported. Keep this open; do not represent the sprites as integrated.
- **ScrapRush:** PRs #5 (finite storm-duration sanitization), #6 (settings and held-input pause lifecycle), and #8 (persistent workshop project chain) remain open. The latest observed Android run [50292622094](https://github.com/mindoblivion/ScrapRush/actions/runs/50292622094) failed. The job-log download endpoint returned a 404 BlobNotFound response, so the failing step/root cause remains unknown. No merge or rerun was attempted.
- **Hero Trials:** PR #12 remains open and mergeable in metadata, but its latest recovered-source build [50297297128](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor/actions/runs/50297297128) failed. Its job-log download also returned 404 BlobNotFound. Keep PR #12 unmerged until the failure can be diagnosed and the recovered-source lint, typecheck, tests and build pass. PR #1 remains a draft source-recovery track.
- **Bloomline:** PRs #1, #3 and #5 remain open; #3 is stacked on #1, and #5 is a draft feature branch. Latest observed Android CI [50294664583](https://github.com/mindoblivion/Bloomline/actions/runs/50294664583) failed, but its job-log download returned 404 BlobNotFound. No source-level failure can be inferred from the run status alone. Do not merge the stack without a reliable green build.
- **Sand & Steel and USA Commander:** no open PRs were returned in the current inventory; previously recorded main-branch quality gates remain the available evidence. This is not a claim of Play release readiness.
- **Frequency Z3R0:** no open PRs were returned; PR #3's previously recorded green quality-gate validation remains the available evidence. Android packaging and the typecheck backlog remain outstanding.

#### Safe next steps

1. Restore downloadable CI logs or a reliable runner for ScrapRush, Hero Trials and Bloomline before consuming more Actions minutes.
2. Import and verify Eldmere's original sprite archive, then complete visual inspection on device.
3. Review Scrap Yard PR #120's deterministic economy change independently from its green CI run; it is not yet merge-ready according to current PR metadata.
4. Keep device-only and Play Console acceptance distinct from source/CI checks. No physical-device test or Play Console action was performed in this sweep.


### Eldmere archive-independent visual fallback — 2026-12-19

The missing `eldmere-sprites-webp-import.zip` is no longer treated as a hard runtime dependency. On the existing Eldmere feature branch, a self-contained React/SVG `ProceduralSprite` was added and wired as the missing-image fallback for item icons, creature portraits and armor previews. The optional WebP existence check now reports the procedural fallback as available when the original pack is absent. The PR description and sprite integration guide were updated: original creator artwork remains a future optional art upgrade, not a prerequisite to rendering the UI.

This is an implementation milestone on the feature branch, **not yet a main-branch release milestone**. PR #17 remains draft and non-mergeable. A direct comparison shows the branch has diverged from main (83 commits ahead, 36 behind); it needs careful conflict reconciliation and green CI before merge. No Actions rerun was triggered due limited capacity, and no claim is made that the new fallback has passed automated tests yet. The mobile HUD, inventory, Bounty Board and Character Sheet still require real-device visual/touch acceptance before release.


### Follow-up implementation and CI evidence — 2026-12-19, 06:15 UTC

- **Eldmere PR #17:** added per-instance SVG gradient identifiers using React `useId` on `feature/eldmere-sprite-assets` (commit `e41940a89822ea1bcbc85ca87c61ec8bc3574e8b`). This prevents multiple procedural icons from sharing the same document-level SVG gradient IDs. The branch still has not run CI after these changes and remains non-mergeable/diverged from main. Do not merge or call the fallback release-validated yet.
- **ScrapRush PR #5 and #6:** current PR metadata says both are mergeable, but their latest observed Android workflow runs failed (runs [49745132100](https://github.com/mindoblivion/ScrapRush/actions/runs/49745132100) and [50012883286](https://github.com/mindoblivion/ScrapRush/actions/runs/50012883286)). The job-log endpoint returns 404 BlobNotFound, so the failing step is unknown. Their changes are source-reviewed only; do not merge without a successful validation route. PR #8 was later closed as superseded by PR #11, which carries the conflict-resolved chain and reward-accounting regression; PR #11 remains the active path pending validation.
- **Hero Trials PR #12:** metadata currently says mergeable, but recovered-source run [50297297128](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor/actions/runs/50297297128) failed. Job logs are not retrievable (404 BlobNotFound). Keep unmerged; no source root cause is established.
- **Bloomline PRs #1, #3 and #5:** current metadata reports mergeable, but observed Android CI runs [50290749835](https://github.com/mindoblivion/Bloomline/actions/runs/50290749835), [50290766312](https://github.com/mindoblivion/Bloomline/actions/runs/50290766312), and [50294664583](https://github.com/mindoblivion/Bloomline/actions/runs/50294664583) all failed. Job logs are unavailable through the connector. Do not merge based on mergeable metadata alone.
- **Scrap Yard Simulator PR #120:** its latest commit has two separate workflow outcomes: web-and-Android-asset CI [50296822315](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50296822315) passed, while the broader CI [50296822245](https://github.com/mindoblivion/ScrapYard-Simulator/actions/runs/50296822245) passed web tests/build/listing/privacy checks but failed Android JVM unit tests after Kotlin compilation succeeded. PR #120 remains draft and non-mergeable. The failure must be diagnosed before merge; this is not a fully green validation.
- **Scrap Yard Simulator main baseline:** merged PR #131 remains the validated Gradle dependency-cache improvement. Do not conflate PR #120's current broader CI failure with the previously green PR #131 validation.

No additional Actions runs were started. The remaining blockers are now explicitly separated into source work, unavailable CI evidence, branch reconciliation, and device/Play Console acceptance.


Eldmere procedural sprite regression coverage was extended on PR #17's feature branch (commit `a70f214f25de63a4ea84135eec02c7ecabfbd3f7`): the sprite-assets test now server-renders item, creature and armor fallbacks together and asserts all SVG gradient IDs are unique. The test is wired to the existing `npm run test:sprite-assets` script, but has not been executed in CI or locally. Main does not currently contain the `ItemSprite`/`CreatureSprite` components, so a direct fast-forward/one-file port is not possible; integration requires reconciling the feature branch's broader 83-ahead/36-behind history, not merely cherry-picking the sprite component.
### 2026-12-19 follow-up — deterministic economy and workshop progression

- **Scrap Yard Simulator PR #120:** source review found production callers of the newly seeded market forecast helpers still omitted the seed, so live day transitions and save migration were not deterministic despite the helper-level seeded tests. Fixed all game call sites to pass the current/next day and changed helper defaults to seed 0. Added a regression test for deterministic default calls. Commits: `5e41b42`, `f5382c1`, `24a5d06`, `c6c1fee`. PR metadata currently reports mergeable, but its broader Android workflow previously failed in JVM unit tests and logs are unavailable. Do not merge until the failure is diagnosed and validation passes.
- **ScrapRush PR #8:** workshop project rewards now increment `lifetimeBoltsEarned` as well as spendable Bolts, consistent with the existing codex-reward accounting. Added harness assertions for counter and Bolt Press progress. Commits: `7d2dc1f`, `6b8ae51`. PR #8 was subsequently closed as superseded by PR #11; the harness and Android build for the active PR #11 branch remain unvalidated.

- **Scrap Yard Simulator PR #120 follow-up:** corrected the second helper default as well: `applyForecastToMultipliers` now defaults to seed 0 (commit `482a8b8`), matching `generateMarketForecast`. Both default helper paths are covered by the new same-input determinism test. This test is still unexecuted pending a safe validation run.

- **ScrapRush PR #8 regression refinement:** the migration harness now starts Bolt Press at 450 lifetime Bolts, claims the first project, and asserts the +50 reward reaches the 500-Bolt threshold (commit `9dfca7d`). This directly verifies reward-driven progression, not just counter mutation. This regression is carried by PR #11; its Java harness and Android validation remain pending.

### Bloomline art-provenance cleanup — 2026-12-19

- Removed every unverified raster image from the current Android source tree: the eight biome banners, valley hero, two texture tiles, launcher foreground bitmap, and all density-specific launcher PNGs. The current tree contains no JPG/PNG assets under `app/src/main/res`.
- Preserved biome panoramas in the repository-owned `BiomeArtCanvas.kt` procedural Compose renderer. Replaced slate/wood raster texture loading with deterministic in-memory bitmap patterns generated by `MaterialSurfaces.kt`; gameplay sluice and surface cards now use these generated tiles. Replaced the launcher bitmap with original vector XML and added API 24+ vector mipmap fallbacks.
- Updated `LICENSES.md` to record the current shipped art as repository-owned procedural/vector work. This clears the known image-provenance blocker for the current source tree; it does not certify the removed images or any future third-party art.
- Android CI run [50481250895](https://github.com/mindoblivion/Bloomline/actions/runs/50481250895) failed on the first push snapshot. GitHub exposed no job steps and the log download returns BlobNotFound, so the failure's cause is unknown; do not attribute it to these changes or claim validation. Later source commits were made after that run and have no recorded green run yet.

### Eldmere branch reconciliation — 2026-12-19

- Closed stale, diverged PR #17 after porting its relevant work to **draft PR #21**, branch `feature/eldmere-assets-mainline`. PR #21 is based on current main and compares as **15 commits ahead / 0 behind**; the old 83-ahead/36-behind history is no longer in the release path.
- PR #21 carries procedural SVG fallbacks, item/creature/armor integrations, the mobile-landscape HUD treatment, and the sprite regression suite. Its current head is `42c1ba9807732080915b74028489f57d6fb4da02`.
- PR #21 remains draft and unvalidated. No green CI, phone landscape acceptance, or production-signed AAB is claimed. Issue #18 remains open because the original creator-made WebP pack has not been imported and physical device checks are outstanding.

### CI refresh — 2026-12-19, 11:30 UTC

- **Bloomline:** Android CI runs [50481250895](https://github.com/mindoblivion/Bloomline/actions/runs/50481250895) and [50481298317](https://github.com/mindoblivion/Bloomline/actions/runs/50481298317) both report failure, but GitHub exposes no job steps (`steps: null`) and both log downloads return BlobNotFound. The failure reason is unknown; do not attribute it to the source changes. The second run includes the latest procedural-texture/launcher changes, but no green validation is recorded.
- **Eldmere PR #21:** the clean-mainline PR's CI run [50481605590](https://github.com/mindoblivion/eldmere-rpg/actions/runs/50481605590) was still in progress at this check. PR #21 is 15 commits ahead / 0 behind current main and remains draft. Await its final CI result before changing status.

### Eldmere PR #21 first CI findings — 2026-12-19

The first clean-branch run [50481605590](https://github.com/mindoblivion/eldmere-rpg/actions/runs/50481605590) built the web app successfully but failed two tests:
- `test:sprite-assets` bundled `react-dom/server` into ESM and hit esbuild's unsupported dynamic require of Node's `stream`. Fixed the script to use `--packages=external` on PR #21 head `b1c850b`.
- The HUD smoke matrix found a 26px target/toast overlap at 740×360. Added a 700–799px shallow-landscape target lane (220px card shifted 20px left) on PR #21 head `d2b89da`.

Both are targeted corrections from actual CI evidence. A new green CI run has not yet been observed; PR #21 remains draft. The previous 560×360, 640×360, 699×420, 800×360, 860×400, 900×405 and 360×640 smoke checks passed in that run.

### Scrap Yard Simulator Dependabot sweep — 2026-12-19

Eight new dependency PRs (#121–#128) were found. All eight are **1 commit ahead / 18 commits behind main**, so none is currently mergeable without rebasing.
- **Green CI:** #122 (framer-motion 15.0.3), #124 (TypeScript 7.0.2), #127 (Kotlin Compose plugin 2.5.0), #128 (Gradle wrapper 9.9.4). Their CI evidence is from the old base and must be rerun after rebase before merge.
- **Failed CI:** #121 (Compose BOM 2026.12.00) fails Android AAR metadata because Compose 1.13.1 requires compileSdk 37.1 while this app compiles against 36.1. Do not merge without a deliberate compileSdk/toolchain compatibility change.
- **Failed CI:** #123 (@vitejs/plugin-react 6.3.1) and #125 (Vite 8.4.4) were raised separately and each fails `npm ci` due to the other's peer-version requirement. They need a coordinated Vite 8 + plugin-react 6 update, not individual merges.
- **Failed CI:** #126 (react-dom / @types/react-dom 19.3.0) conflicts with the current React 18 type packages. Do not merge this isolated bump; React and type versions must remain aligned.
No Dependabot rebases or extra Actions runs were requested in this pass because of the repository's limited Actions budget.

### Open work-package audit — 2026-12-19

| Repository | Open work package | Current evidence / remaining gate |
|---|---|---|
| Eldmere | #18 mobile-landscape immersion | Clean-mainline draft PR #21 carries the fallback and HUD work; first CI exposed two issues now corrected, but no green rerun or physical-phone acceptance. Original creator-made archive remains unavailable. |
| Sand & Steel | #329 device acceptance; #575 low-end performance and Play policy | Existing CI/source hardening is not device evidence. Real low-end device metrics, full duel, save lifecycle, offline, policy and Play Console checks remain owner/device gates. |
| Scrap Yard Simulator | #119 between-job yard contract | Existing mill contracts are visible in ObjectiveTracker and settle through sales; PR #120 improves deterministic generation. Still needs full repeatable-contract end-to-end/UI evidence and a green Android JVM run. |
| ScrapRush | #7 workshop milestone chain | PR #11 now carries the conflict-resolved four-step chain and reward-driven lifetime Bolt progress; Java harness/Android build remain unvalidated. PR #5/#6 remain separate and unvalidated. |
| Hero Trials | #9 complete-run transaction | PR #12 centralizes completion and guards duplicate callbacks in memory, but writes remain separate and lack the durable staged transaction requested by the issue. |
| Bloomline | #4 biome mastery | Asset-provenance gap is cleared in source by removing unverified raster files and replacing with procedural/vector art. Biome mastery is not implemented; Android CI failure has no accessible job steps/logs. |
| Frequency Z3R0 | #1 offline-ready vertical slice | Still a web prototype; offline asset audit, full quest-to-boss regression, focused typecheck and Android packaging remain open. |

No open PR is currently safe to merge: feature PRs have unresolved CI or branch validation, and new Scrap Yard Dependabot PRs are 18 commits behind main. Four dependency PRs had green checks on stale bases; the others have concrete peer/API blockers recorded above. No production signing key or Play upload task was attempted.

### Hero Trials PR #12 transaction follow-up — 2026-12-19

- Implemented a durable run-completion ID in the save (bounded to the latest 100), plus a staged journal containing the absolute post-run save snapshot and stable run-history row. The save and profile now commit in one write; history is an idempotent upsert by completion ID. Startup and subsequent completions replay any pending journal. Explicit profile reset discards a staged transaction.
- Game session IDs are scoped by game instance and local pass-and-play player. Integration tests now cover an interrupted history write, primary-save failure/recovery, duplicate replay and distinct pass-and-play IDs.
- PR #12 head: `0b501bbc7f0ca96a17266f73d8c3cd74ef6888c2`; PR metadata says mergeable. Its latest workflow [50482178506](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor/actions/runs/50482178506) failed before GitHub exposed any job steps; log download returns BlobNotFound. The source changes are not validated yet. Do not merge until a full recovered-source test/lint/typecheck/build run succeeds.

## Portfolio recheck — 2026-12-20 (latest state supersedes earlier rows)

- **Eldmere PR #21 merged** (`b888aaff`) after CI [50696954599](https://github.com/mindoblivion/eldmere-rpg/actions/runs/50696954599) passed build, test:all, browser smoke and performance. Includes procedural sprite fallback, unique SVG gradient references, mobile-landscape HUD and 560/699px smoke viewports. Physical phone and Play gates remain.
- **Scrap Yard Simulator:** PR #120 merged; PR #134 dependency majors merged with both Web/Android asset CI and CI green; PR #133 Data Safety answer update merged. No open PRs in latest inventory. Device, production signing and Play Console gates remain.
- **ScrapRush:** PR #8 closed as superseded by #11. PR #11's workshop project chain includes reward-driven lifetime Bolts accounting and a regression reaching the 500-Bolt Bolt Press threshold. PR #11, #5 and #6 remain open; recent Android builds failed and log blobs are unavailable.
- **Hero Trials:** PR #1 remains draft source recovery; PR #12 targets the recovery branch, not main. The latest recovered-source workflow failed with unavailable logs; main still lacks a playable application source tree.
- **Bloomline Alpha:** PR #1 (music/audio lifecycle), #3 (save hydration gate, stacked on #1), and #5 (27 biome mastery goals, compact-screen collapse) remain open. Recent Android CI runs failed; logs and step summaries are unavailable. Do not merge until the root failure is recoverable and validation passes.
- **Frequency Z3R0:** PR #8 removed Base44 auth/cloud-save scaffolding; quality gate [50685576138](https://github.com/mindoblivion/Frequency-Z3R0/actions/runs/50685576138) passed. Android packaging, focused gameplay regressions and offline asset localization remain.
- **Sand & Steel:** PR #625 merged; Environment and Main quality gates [50588285171](https://github.com/mindoblivion/Sand-and-Steel/actions/runs/50588285171) and [50588285164](https://github.com/mindoblivion/Sand-and-Steel/actions/runs/50588285164) passed. Dec 20 owner ruling narrows v1.0 to the Colosseum-only slice; device and Play gates remain.
- **War Commander:** rename PR #24 merged; CI [50614424507](https://github.com/mindoblivion/War-Commander/actions/runs/50614424507) passed. Device QA/screenshots, signing and Play closed testing remain.

Do not treat a mergeable PR as validated. No failed workflow was rerun because monthly Actions capacity is constrained. Missing log blobs are unknown causes, not proof of a source defect.

### Post-merge source follow-ups — 2026-12-20

- **Sand & Steel:** the Colosseum-only v1.0 scope gate is now in main and blocks race entry and racing purchases while retaining owned racing records/previews. Existing source-string tests were aligned and a new release-scope test asserts the disabled entry state. These commits followed the green PR #625 checks and do not yet have a recorded post-change CI result.
- **Eldmere:** post-merge main commit `de70f2d` improves compact HUD action accessibility and adds a Craft action. PR #21's successful CI predates this commit; the new main head needs a later validation run.
- **Frequency Z3R0:** `d14c8c8` adds a PWA icon and landscape web manifest; it does not create an Android wrapper.
- **Scrap Yard Simulator/ScrapRush:** latest main commits are listing/README copy-only changes. **War Commander/Bloomline Alpha:** latest main commits are README/store/device documentation updates.

### Hero Trials live Base44 source access — 2026-12-20

The connected Base44 app list confirms the original app **“Hero's Trails (wip) (Copy)”** is still present (app ID `6a6e568f57eb4d23d5c00606`). However, Base44 reports the workspace is out of integration credits and has paused sandbox-bridge tools. I stopped without retrying. The GitHub recovery snapshot remains inspectable, but the live Base44 workspace cannot currently be rechecked or exported again. To resume live-source reconciliation, the owner must add Base44 integration credits or wait for renewal; no GitHub source was changed based on an assumption about the inaccessible app.

### Review-safety status — 2026-12-20

To prevent accidental merge of code with failed/unavailable validation, these open PRs were converted to draft and their bodies now state the evidence gap: ScrapRush #5/#6/#10, Hero Trials #12, and Bloomline Alpha #1/#3. ScrapRush #11 and Bloomline #5 were already draft. These are review-state changes only; no CI reruns were started. Reopen for review only after the corresponding tests/builds pass.

## Complete repository inventory — 2026-12-20

The linked GitHub account currently exposes 14 repositories under `mindoblivion`. The active game portfolio is eight Android game repositories plus one separate web product:

- **Android game portfolio:** Eldmere RPG, War Commander (formerly USA Commander), Sand & Steel, Scrap Yard Simulator, ScrapRush: Hoard Survival, Hero Trials, Bloomline Alpha, Frequency Z3R0.
- **Separate web product:** **Duelz** — a play-money simulated-casino / sportsbook application. It has no Android wrapper, package ID or CI workflow and is not included in the current Play upload queue. A dedicated [Duelz release-readiness audit](https://github.com/mindoblivion/Duelz/blob/main/RELEASE-READINESS.md) records its single-instance server constraint, web deployment gates and Play-policy-sensitive disposition. Keep its currency strictly non-purchasable/non-redeemable and do not assume Android eligibility without a separate policy review.
- **Supporting repositories, not standalone games:** `Glb-files-for-military-vehicles` (3D asset library), `scrapyard-privacy` and `game-privacy` (privacy-policy sources), `game-dev-toolkit` (shared development/audit tooling).
- **Archived placeholder:** `123` (archived README-only AI Studio stub; not a game release target).

Duelz's play-money-only claim and current lack of real-money deposits/cashout are recorded in its README and release audit. Google Play's current [Real-Money Gambling, Games, and Contests policy](https://support.google.com/googleplay/android-developer/answer/9877032) distinguishes licensed real-money gambling from other content; the product still needs accurate simulated-gambling content rating and a separate submission review if Android distribution is ever considered.

**Repository-location exception:** the separate **Scrapyard Singularity** project referenced in prior planning is not present as a standalone repository in the 14-repository inventory visible to this GitHub connection. No code was guessed or changed for it. Its repository may be under another owner/account or still need to be created/imported; it remains outside the verified board until its source location is available.

ScrapRush clarification: PR #10 (four original Blender wave-3 props) is also open as draft after its Android build failed without accessible job logs; it is not merged. PR #11 remains the resolved workshop-chain path, and #5/#6 are draft until validation.

### War Commander repository identity and release gate — 2026-12-20

The former `mindoblivion/USA-Commander` repository now resolves to the canonical `mindoblivion/War-Commander` repository. Its main branch currently has a recent README-only commit (`395e52e`); no workflow run was attached to that documentation commit. The latest recorded full release-quality run in `PLAY.md` remains `50365795041` on `44f4fe6d6ef4` (Dec 18), and it passed the Android offline bundle, unit tests, release lint, APK/AAB packaging, ephemeral signer checks, 16 KB checks and merged-manifest permission validation.

Important unresolved owner decision: the Android package ID remains `com.phatass.usacommander`. `PLAY.md` explicitly says confirm it before first Play upload because it cannot be changed after publication. Do not silently rename it; confirm whether the existing package is already registered or must be retained before any upload. Production signing and Play Console declarations remain owner-controlled, and device acceptance/screenshots remain unverified.

### Eldmere merged and post-merge release checks — 2026-12-20

PR #21 (`feature/eldmere-assets-mainline`) merged to `main` as `b888aaff99a44ed82eaf375eab25d7d8d7304363`. This is the clean-mainline port of the procedural sprite fallback, item/creature/armor integration, and mobile-landscape HUD. The original user-created WebP pack remains optional and not imported.

Post-merge CI run `50697197809` passed both jobs: npm install, production build, full `test:all` suite, Playwright Chromium install, mobile HUD smoke and performance checks. Android bundle run `50697197746` passed web suites, debug APK build, release rehearsal APK/AAB build with a throwaway key, signature/R8 WebView bridge checks, and emulator boot/launch. The production-key-signed AAB steps were skipped because no production key was supplied; rehearsal artifacts are not for Play. Physical Android landscape/touch acceptance remains open.

### Scrap Yard Simulator deterministic economy merged — 2026-12-21

PR #120 is now merged to main as `584ca3ec7ce53f98cab07ede2b44dea41cb58317`. Its deterministic mill-contract and market-forecast generation, including explicit production day seeds and deterministic helper defaults, are on main. The latest main CI run `50682967449` passed Android Kotlin compilation, Android JVM unit tests, web Vitest, production Vite build, dependency audit, Play listing and privacy-policy checks. This supersedes the older unresolved JVM failure for the previous main revision. Physical-device acceptance and Play Console acceptance remain separate gates.

## Portfolio checkpoint — 2026-12-21

This is a source/CI checkpoint, not a claim that every title is physically tested or Play-approved.

| Repository / game | Current engineering evidence | Remaining release gate |
|---|---|---|
| Eldmere RPG | PR #21 merged; post-merge web tests, landscape Chromium smoke/perf, Android debug/rehearsal build and emulator launch all passed (runs 50697197809 / 50697197746). | Physical Android landscape/touch acceptance; production-key AAB. |
| Scrap Yard Simulator | PR #120 merged; main CI 50682967449 passed Android Kotlin compile/JVM tests, Vitest, web build, dependency audit, listing and privacy checks. | Physical-device acceptance and final Play Console checks. |
| Sand & Steel | Latest main CI revealed one TypeScript union-narrowing error and five stale Circus-scope assertions. Fixed the narrowing and updated tests to match the Colosseum-only release contract; fresh Environment + Android rehearsal runs were queued/in progress at the checkpoint. | Confirm fresh CI green, then device career/combat/save acceptance; production signing and Console remain separate. |
| War Commander (formerly USA Commander) | Main CI 50685148345 passed; latest full Android release-quality evidence remains run 50365795041, including APK/AAB rehearsal and signer/manifest checks. | Confirm immutable package ID `com.phatass.usacommander` before first upload; production upload-key workflow, physical-device acceptance and Console. |
| Frequency Z3R0 | Main quality gate 50686091962 passed tests/lint/build/audit. | Still web-only: localize remote media, resolve typecheck backlog, add Android wrapper, then device and Play gates. |
| ScrapRush / Hoard Survival | PR #11 is the conflict-resolved workshop chain; main Android run 50682945576 failed but its log blob is unavailable. PRs #5 and #6 remain draft. | Identify current Android failure from a retained log; run harness/build; device pause and workshop acceptance. No merge claim. |
| Hero Trials: Horde Survivor | PR #12 contains recovered-source lifecycle, save and run-completion work; latest recovered-source run 50588035277 failed and its log blob is unavailable. | Diagnose failure, reconcile complete source to main, then verify web and Android packaging. |
| Bloomline | PRs #1/#3/#5 remain open/draft; latest biome-mastery Android CI 50697036570 failed and its log blob is unavailable. | Diagnose Android build/test failure, validate stacked PRs, then device gameplay and release gates. |

**Actions budget:** no new runs were manually dispatched as part of this checkpoint; the Sand & Steel runs were automatic push-triggered checks after source/test corrections. No production signing secrets were created or changed.

- **Sand & Steel update (2026-12-21):** Environment gate run `50698933416` on `819cc8baff75dd2a535b6fd49b4aef018505cfff` passed typecheck, Biome, unit/surface suite, collision harness, combat harness, and production build/startup asset checks. The separate Android rehearsal run `50698933425` was still in progress at the time of this note.

### Portfolio continuation — 2026-12-21 (Sand rehearsal + ScrapRush UI correction)

- **Sand & Steel:** Android rehearsal run [50699122721](https://github.com/mindoblivion/Sand-and-Steel/actions/runs/50699122721) completed successfully. The full suite and typecheck passed; the temporary-signed rehearsal AAB passed signature and 16 KB compatibility checks; the APK passed signature verification; both rehearsal artifacts uploaded and temporary signing material was removed. The production-signed release job was skipped because no production key was supplied. These artifacts are not Play upload candidates. Device acceptance and owner-controlled production signing/Console gates remain.
- **ScrapRush PR #11:** added a safe-area-aware, responsive five-tab Workshop layout. The PROJECTS tab now shares computed tab width, spacing and start position with its touch hitbox, preventing visual/touch geometry drift on narrow screens. Commit `9e9ab3ce0b00aba2058316fbdf749d6566041f61` is on the existing draft PR branch. No new Actions run was dispatched and the commit is not yet validated or merged.
- **ScrapRush, Hero Trials and Bloomline:** the previously failed workflow runs still do not expose usable job logs through the available GitHub connection. No root cause is asserted and no speculative merge was made. ScrapRush #11 remains draft; Hero Trials #12 and Bloomline #1/#3/#5 remain gated on reliable validation.
- **Actions budget:** no manual workflow run was dispatched during this continuation.


### Frequency Z3R0 local-save test hardening — 2026-12-21

- Opened draft PR [#9](https://github.com/mindoblivion/Frequency-Z3R0/pull/9) (`test/harden-local-save-selection`), head `9775926080418652106cada5880ad5c7125708c6`.
- Removed stale cloud-save terminology from the timestamp selector, which now explicitly describes the local-snapshot comparison contract.
- Added smoke assertions for non-numeric timestamps and equal-timestamp tie behavior. The selector's existing deterministic behavior is unchanged.
- PR #9 is not merged; automated CI has not yet been confirmed for this head. Frequency Z3R0 remains web-only with remote media localization, broader typecheck, Android wrapper, device and Play gates outstanding.
- No workflow was manually dispatched.


- **Merge follow-up (2026-12-21):** PR #9's pull-request quality run `50748375684` completed successfully: `npm ci`, music and persistence smoke tests, lint, production build and `npm audit --audit-level=low` all passed. PR #9 was marked ready and squash-merged as `bcb100de10186b73c2f46012065e4c72f8851fe4`. No post-merge push run was returned by the workflow lookup; the successful PR run is the validation evidence.


### Hero Trials transaction-journal hardening — 2026-12-21

- Updated draft PR [#12](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor/pull/12) on `fix/audio-lifecycle-rebased` (head `e60d3509424c985b6a3f7a303a5b318d2375f199`).
- Completion journal reads and writes now reject arrays, unsupported schema versions, and mismatched completion IDs. Added an integration regression test that verifies unsupported/malformed journals are preserved and not replayed.
- This is source-level hardening only. No CI run or local Android validation has been performed for this follow-up; PR #12 remains draft and unmerged pending lint, typecheck, tests, build and device acceptance.


- **Hero Trials validation recheck (2026-12-21):** PR #12 head `e60d3509424c985b6a3f7a303a5b318d2375f199` automatically received recovered-source run [50748783230](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor/actions/runs/50748783230), which failed. The single job is marked failed, but the job-log blob returns `BlobNotFound`; no failing step or root cause can be established. The added journal-schema guard and regression test are therefore unvalidated. PR #12 remains draft; do not merge.


### ScrapRush Blender wave-3 asset inspection — 2026-12-21

- Reviewed draft PR #10's four new OBJ/MTL pairs (hero bot, turret nest, energy pylon, scrap drone) and the arena integration in `feat/blender-wave3-props`.
- Static geometry inspection found 1,718 / 1,340 / 2,140 / 2,022 vertices respectively, with 1,666 / 1,330 / 2,218 / 2,090 faces. All four OBJ files declare their matching MTL file; every referenced face index is valid and every used material name is present in its paired MTL. Bounds are finite and ground-origin Y is zero for all four props.
- The scatter list and model-load list both contain the same 33 prop identifiers; the resume scatter creates 56 instances. This inspection did not parse the assets with LibGDX ObjLoader, render them, or prove Android packaging/performance. PR #10 remains draft and unmerged because its Android build failed with unavailable logs; static OBJ consistency is not a substitute for the required Android build.
- No new Actions run was dispatched. No production signing material was touched.


### ScrapRush Workshop project-chain source trace — 2026-12-21

- Reviewed the current PR #11 source path from collection through persistence: Scrap gems increment both run and lifetime Scrap; elite Brute defeats increment the lifetime elite counter; Bolts earned from Foreman and run payout paths increment the lifetime Bolt counter; project claims are one-time, ordered, grant the listed reward and serialize through the meta save block.
- The Workshop tab's draw geometry and touch hitboxes use the same two-column card calculations, and the claim handler persists successful rewards via `saveRun()`. The narrow-screen five-tab row uses one shared computed geometry for rendering and touch.
- This is a source trace only, not an Android runtime/build result. PR #11 remains draft/unmerged pending a valid Android build and harness run; no Actions workflow was dispatched.


### Hero Trials retryable completion guard — 2026-12-21

- Draft PR #12 now releases its in-memory completion claim when any durable save/profile/history write fails. A later terminal callback can retry the same completion ID; the existing journal and completion-ID checks keep recovery idempotent.
- Added a guard regression test for claim, duplicate rejection, release and reclaim. Commits `bf86911`, `6ef0b04`, and `704b65a` on `fix/audio-lifecycle-rebased`.
- No workflow run was returned for the new head, and no local test/build was executed. PR #12 remains draft/unmerged; validation is still required.

### Portfolio continuation — 2026-12-21 (latest PR-head recheck)

- **Hero Trials PR #12:** Current head is `704b65aa119dcc5fb91d4a55457eacec4b079717` on `fix/audio-lifecycle-rebased`, targeting `recovery/base44-source-export`. The retry-after-failed-save guard release is present in the Game page and the guard module. The durable transaction journal is replayed before a new completion is staged; failed journal recovery returns a save failure rather than applying a second payout. Latest automatic recovered-source run `50749375311` failed. GitHub exposes only one failed job and no step list/log blob, so the failing command remains unknown. PR #12 stays draft/unmerged. The new retry correction is not CI-validated.
- **ScrapRush PR #10:** Rechecked current draft head `54e1f014e4dc9560a2c8dee1cc196b622554841a`. The four wave-3 OBJ/MTL assets and their model identifiers remain consistently wired into the model-load list and scatter list; no new source defect was established from the static review. The prior Android build failure still has no accessible job-step log. No LibGDX runtime parse, Android packaging or device render validation is claimed; keep draft/unmerged.
- **Bloomline:** Latest Android run `50697036570` still reports a single failed job with no steps or retrievable log. Repeated historical failures exist, but absent logs do not establish a common root cause. PR #1/#3/#5 remain gated; do not guess at a fix or merge.
- **Validation and release policy:** No manual Actions run was dispatched. No production signing keys or secrets were created or changed. Physical-device acceptance and owner-controlled Play Console tasks remain separate from code/CI.

### ScrapRush outstanding maintenance PR review — 2026-12-21

- Reviewed open PR #5: `runBestStormTime` now clamps corrupt, non-finite and out-of-range persisted values to the 30-day ceiling; its migration harness covers NaN, positive/negative infinity and a valid unchanged value.
- Reviewed open PR #6: Android pause now persists an in-progress Settings slider value before clearing the drag pointer, and resets furnace hold-to-confirm progress so backgrounding cannot complete an interrupted hold. Device acceptance checklist includes both interruption cases.
- These are focused, plausible correctness fixes, but the PRs remain open. This review did not execute the Java migration harness or Android build; merge only after the repository's normal quality gate is green.


### Portfolio continuation — 2026-12-21 (retry guard and stacked PR review)

- **Hero Trials PR #12:** Rechecked the current `fix/audio-lifecycle-rebased` head `704b65aa119dcc5fb91d4a55457eacec4b079717`. Confirmed the retry-release regression test is present in `base44-source/scripts/runCompletionGuard.test.js` and verifies claim → duplicate rejection → release → reclaim → duplicate rejection. The Game page releases the in-memory claim when any durable write fails. The latest run `50749375311` has one failed job, but its job log still returns `BlobNotFound`; the failing step is unknown. No CI or local execution is claimed; keep PR #12 draft/unmerged.
- **ScrapRush PRs #5/#6:** Re-reviewed the current patch and PR metadata. The finite storm-duration migration cases cover NaN, both infinities and a valid unchanged value. The pause fix flushes an active Settings slider and resets interrupted furnace hold progress. Both remain draft because Android builds/harnesses and physical-device lifecycle acceptance are not verified.
- **ScrapRush PRs #10/#11:** Confirmed current heads remain `54e1f014e4dc9560a2c8dee1cc196b622554841a` and `9e9ab3ce0b00aba2058316fbdf749d6566041f61` respectively; no new successful Android validation is available. Keep both draft/unmerged.
- **Bloomline PRs #1/#3/#5:** Re-reviewed startup hydration/retry, music/audio lifecycle cleanup, and biome mastery claims. No additional definite source defect was established. The existing Android failure still lacks accessible job-step logs; do not guess at a fix or merge the stacked changes without validation.
- **Validation discipline:** No workflow was manually dispatched. No production signing material was created or changed. Device and Play Console gates remain separate from engineering/CI.


### Frequency Z3R0 — offline title fallback work (2026-12-21)

- Found a concrete offline resilience gap: the title screen depended on a Base44-hosted PNG with no image-load fallback. Added a procedural CSS/grid title-card fallback on draft PR #10 (`fix/offline-title-art-fallback`, commit `4cff23e44cc19792a24f9b808463a562804e5328`). Start controls remain rendered when the key-art request fails.
- This is a narrow mitigation, not full media localization. The intro cinematic and player/Warden GLBs still depend on Base44-hosted URLs; the generic Wix image fallback also remains external. Those dependencies block an offline-ready Android release until assets are archived, rights/dependencies verified, and runtime references localized or consciously retained with tested network behavior.
- PR #10 is draft and source-only. No local build/test was run; keep unmerged until the normal quality workflow and offline/device checks pass.


### Frequency Z3R0 intro loading resilience — 2026-12-21

- Extended draft PR #10 (`fix/offline-title-art-fallback`) with a 15-second loading timeout for the remotely hosted intro cinematic. If the video never becomes playable, the existing fade/finish path advances to the title screen instead of leaving an indefinite spinner. Commit `4b6c4917367d41b8201a8c25f839bbe234e500cf`.
- PR #10 remains draft/unmerged. The latest head has no reported quality-workflow result and no local build/test was run. External player/Warden GLBs and the generic Wix image fallback remain unresolved; the app still has no Android wrapper.
- No Actions workflow was manually dispatched; no production signing material was touched.


### Frequency Z3R0 offline title/intro resilience merged — 2026-12-21

- PR #10 merged to main as `aaf9a1652acac7cb1115ef85a87123a8058345ca`. Procedural title-card fallback now preserves the start screen when hosted key art fails; a 15-second intro-video load timeout prevents an indefinite loading screen by advancing to the title.
- Pull-request quality run [50889937410](https://github.com/mindoblivion/Frequency-Z3R0/actions/runs/50889937410) passed npm ci, tests, lint, production build and npm audit. This does not establish offline media availability or Android readiness. Player/Warden GLBs and generic Wix image fallback remain external, and Android wrapper, broader typecheck, device and Play gates remain open.


- **Frequency Z3R0 post-merge confirmation:** mainline push run [50890124250](https://github.com/mindoblivion/Frequency-Z3R0/actions/runs/50890124250) completed successfully on merge commit `aaf9a1652acac7cb1115ef85a87123a8058345ca`, confirming the configured web quality gate on main after PR #10. This does not close remote media localization, broader typecheck, Android packaging, device or Play gates.
