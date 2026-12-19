# Integration Status

## Shared repository
- [x] Empty repository verified: `mindoblivion/game-dev-toolkit`, default branch `main`.
- [x] Toolkit README, machine-readable registry, shared baseline, game profiles and audit workflow committed.
- [x] Project-specific `AGENTS.md` guidance merged into eight game repositories: Eldmere, Sand & Steel, Scrap Yard Simulator, ScrapRush, Hero Trials, USA Commander, Bloomline and Frequency Z3R0.
- [ ] Install agent skills in the actual development environment.
- [ ] Validate each tool against the current coding-agent host.
- [ ] Add CI checks where the game stack supports them.
- [ ] Run a first tool-assisted audit of each project after the agent host is configured.

## Merged project integrations

| Repository | Integration |
|---|---|
| [Eldmere](https://github.com/mindoblivion/eldmere-rpg) | [PR #20](https://github.com/mindoblivion/eldmere-rpg/pull/20) merged |
| [Sand & Steel](https://github.com/mindoblivion/Sand-and-Steel) | [PR #622](https://github.com/mindoblivion/Sand-and-Steel/pull/622) merged |
| [Scrap Yard Simulator](https://github.com/mindoblivion/ScrapYard-Simulator) | [PR #130](https://github.com/mindoblivion/ScrapYard-Simulator/pull/130) merged |
| [ScrapRush](https://github.com/mindoblivion/ScrapRush) | [PR #9](https://github.com/mindoblivion/ScrapRush/pull/9) merged |
| [Hero Trials](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor) | [PR #14](https://github.com/mindoblivion/Hero-Trials-Horde-Survivor/pull/14) merged |
| [USA Commander](https://github.com/mindoblivion/USA-Commander) | [PR #19](https://github.com/mindoblivion/USA-Commander/pull/19) merged |
| [Bloomline](https://github.com/mindoblivion/Bloomline) | [PR #6](https://github.com/mindoblivion/Bloomline/pull/6) merged |
| [Frequency Z3R0](https://github.com/mindoblivion/Frequency-Z3R0) | [PR #2](https://github.com/mindoblivion/Frequency-Z3R0/pull/2) merged |

These were documentation-only integrations. No game runtime code, package dependencies, CI workflows, signing configuration or release artifacts were changed.

## Important
A GitHub repository can hold manifests, profiles and workflows, but it cannot by itself install software into a developer's machine or configure an external agent session. Those steps must be performed in the target environment.

## Tool-specific notes
- REA is an optional local investigation workflow, not a blanket dependency.
- Graphify and Scrapling have runtime dependencies; install only where justified.
- Last30Days optional sources may need credentials; credentials must remain local/secret-managed.
- Taste's browser review flow may need Playwright and Chromium.
- Impeccable and Hallmark overlap in UI review; use one as the primary gate and the other for targeted second opinions rather than duplicating noisy checks.
- All upstream tools remain independently versioned; pin versions after compatibility testing.
