# Repository Audit Workflow

1. Identify the repository, default branch, active branches, recent commits and current worktree state.
2. Read README, package/build manifests, CI workflows, app configuration, tests and release documentation.
3. Map entry points, runtime architecture, persistence, platform wrappers and external services.
4. Run existing checks without changing behavior: install/build/test/lint/typecheck as supported.
5. Inventory incomplete gameplay, broken flows, placeholders, missing assets, accessibility issues and release blockers.
6. Rank findings: P0 release/security blocker, P1 core gameplay or stability, P2 completeness/polish, P3 optional improvement.
7. Propose the smallest coherent change; add regression tests and update docs.
8. Implement in a scoped branch, run checks, inspect diff and open a PR when branch permissions allow.
9. Merge only when checks pass and no unresolved high-risk findings remain.
10. Record device-only and Play Console tasks separately. Never infer a pass from an unrun check.
