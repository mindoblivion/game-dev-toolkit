# Integration Status

## Shared repository
- [x] Empty repository verified: `mindoblivion/game-dev-toolkit`, default branch `main`.
- [x] Initial toolkit structure and registry committed.
- [ ] Install agent skills in the actual development environment.
- [ ] Validate each tool against the current coding-agent host.
- [ ] Integrate selected tools into individual game repositories.
- [ ] Add CI checks where the game stack supports them.

## Important
A GitHub repository can hold manifests, profiles and workflows, but it cannot by itself install software into a developer's machine or configure an external agent session. Those steps must be performed in the target environment.

## Tool-specific notes
- REA is an optional local investigation workflow, not a blanket dependency.
- Graphify and Scrapling have runtime dependencies; install only where justified.
- Last30Days optional sources may need credentials; credentials must remain local/secret-managed.
- Taste's browser review flow may need Playwright and Chromium.
- Impeccable and Hallmark overlap in UI review; use one as the primary gate and the other for targeted second opinions rather than duplicating noisy checks.
- All upstream tools remain independently versioned; pin versions after compatibility testing.
