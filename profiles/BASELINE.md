# Shared Game Quality Baseline

Apply this checklist during repository audits and feature work. Tailor it to each game's actual platform and design.

## Product completeness
- A coherent core gameplay loop with clear goals, meaningful progression and a satisfying session end/restart.
- Onboarding/tutorial that teaches the actual controls.
- Menus, pause, settings, audio controls and graceful recovery from interruption.
- Save/load behavior with versioning, corruption handling and safe migrations where applicable.
- No dead-end buttons, placeholder copy, missing critical content or broken navigation.

## Feel and presentation
- Distinct visual identity consistent with the game's setting and genre.
- Responsive input feedback: animation, particles, haptics and sound where appropriate.
- Procedural graphics when they materially improve scalability or fill gaps; do not replace authored assets where fidelity matters.
- Separate title-screen and gameplay music identities when appropriate; keep music below important gameplay cues.
- Readable typography, strong contrast and clear state communication.

## Mobile and performance
- Correct safe-area handling and no clipped controls on supported aspect ratios.
- Touch targets and gestures appropriate to the device.
- Stable frame pacing, controlled memory use, asset loading and lifecycle handling.
- Test low-end and target devices where available; document untested device risks.
- Offline behavior and permissions are explicit and minimal.

## Engineering
- Reuse existing architecture and dependencies before adding new ones.
- Tests for gameplay rules, persistence, economy and critical state transitions.
- Type checking, linting and production build pass.
- No secrets, debug bypasses, test-only content or placeholder signing configuration in release artifacts.
- Dependency and license review for new packages and assets.

## Release evidence
- Record exact commit, build command, artifact identity and test output.
- Separate automated checks from physical-device validation.
- Separate code readiness from Google Play Console declarations, content rating, privacy, data safety, store listing and signing tasks.
