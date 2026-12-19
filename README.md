# Game Dev Toolkit

A shared, version-controlled development toolkit for the MindOblivion game portfolio.

This repository coordinates reusable agent skills, research tools, design review practices, and project-specific quality gates. It is separate from game source repositories so improvements can be reused without coupling every game to every tool.

## Included integrations

| Tool | Purpose | Integration |
|---|---|---|
| [Ponytail](https://github.com/DietrichGebert/ponytail) | Lean implementation, repository audit, review and test discipline | Agent workflow; follow upstream setup |
| [REA](https://github.com/morluto/rea) | Evidence-led investigation of app/game behavior | Optional local tool; only inspect software we own or are authorized to inspect |
| [Hallmark](https://github.com/Nutlope/hallmark) | Design-system-led UI creation and review | Agent skill / design workflow |
| [Graphify](https://github.com/Graphify-Labs/graphify) | Codebase graph and dependency understanding | Optional local CLI and agent integration |
| [Last30Days](https://github.com/mvanhorn/last30days-skill) | Current market, community and trend research | Research skill; some sources depend on credentials |
| [Taste](https://github.com/senlindesign/taste-skill) | Visual direction and interface critique | Design research skill; browser automation may require Playwright |
| [Humanizer](https://github.com/blader/humanizer) | Natural dialogue, UI copy and descriptions | Writing skill |
| [Scrapling](https://github.com/D4Vinci/Scrapling) | Web extraction for permitted public research | Optional Python / MCP tool; respect site terms, privacy and rate limits |
| [Impeccable](https://github.com/pbakaus/impeccable) | UI critique, responsive, accessibility and polish checks | Agent skill plus optional CLI detector |
| [Diagram Design](https://github.com/cathrynlavery/diagram-design) | Architecture, system and gameplay diagrams | Agent skill |

## Install agent skills

From a project root, use the official Skills CLI. Review each upstream repository and license before use.

```bash
npx skills add DietrichGebert/ponytail
npx skills add Nutlope/hallmark
npx skills add Graphify-Labs/graphify
npx skills add mvanhorn/last30days-skill
npx skills add senlindesign/taste-skill
npx skills add blader/humanizer
npx skills add pbakaus/impeccable
npx skills add cathrynlavery/diagram-design
```

Impeccable also documents `npx impeccable install` followed by its project initialization. Follow its upstream docs for the supported agent host.

Additional setup:
- Graphify requires Python 3.11.5–3.14 and recommends `uv`; follow upstream platform-specific instructions and select the correct agent.
- Taste's documented Claude workflow uses Playwright MCP; Chromium may download on first browser navigation.
- REA uses local analysis tooling and its own setup flow: `npx rea-agents setup`.
- Scrapling browser features need optional dependencies and browser setup. Avoid installing extras unless needed.
- Last30Days optional sources may require credentials. Never commit API keys or local configuration.

## Operating rules

1. Inspect architecture, build commands, tests, target devices and branch state before editing.
2. Use only tools relevant to the task; do not install every dependency into every game.
3. Preserve gameplay, progression, save formats and economy unless a scoped change is justified and tested.
4. Check touch targets, safe areas, performance, memory, loading and offline behavior as applicable.
5. Run existing tests/build/typecheck/lint; add regression coverage for changed logic. Report unrun checks.
6. Track asset creator, source, license, attribution and commercial-use status.
7. Never commit signing keys, passwords, tokens, private user data or production secrets.
8. Keep physical-device checks and Play Console tasks separate from code/CI tasks. Never claim release readiness without evidence.

## Game profiles and workflows

- [Shared quality baseline](profiles/BASELINE.md)
- [Eldmere](profiles/ELDMERE.md)
- [Scrap Yard Simulator](profiles/SCRAP-YARD-SIMULATOR.md)
- [Sand & Steel](profiles/SAND-AND-STEEL.md)
- [ScrapRush](profiles/SCRAPRUSH.md)
- [Repository audit workflow](workflows/repository-audit.md)

## Structure

- `manifest/tools.json`: machine-readable tool registry.
- `profiles/`: shared and game-specific priorities.
- `workflows/`: repeatable audit and review procedures.
- `docs/INTEGRATION_STATUS.md`: verified status and limitations.

## Status

The toolkit repository and its initial profiles are committed. This does not install tools into a developer machine or configure an external agent session. Actual project integrations must be made and verified in each target environment.


## Installation and portfolio status

- [Tool installation guide](docs/TOOL-INSTALLATION.md)
- [Workspace bootstrap script](scripts/install-toolkit.sh)
- [Portfolio audit, 2026-12-19](docs/PORTFOLIO-AUDIT-2026-12-19.md)
