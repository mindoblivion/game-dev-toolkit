# Tool installation guide

## Important distinction

This repository stores shared profiles and installation automation. GitHub cannot install software into a developer workstation or configure a separate AI-agent host. Run the bootstrap script in the actual workspace where the coding agent operates.

## Bootstrap

From a checked-out game repository, run:

    bash /path/to/game-dev-toolkit/scripts/install-toolkit.sh

Project scope is the default. To install portable skills globally for the current user:

    SCOPE=global AGENT_PLATFORM=codex bash /path/to/game-dev-toolkit/scripts/install-toolkit.sh

Use the exact platform identifier accepted by the Skills CLI version in use. Upstream examples include codex, claude-code, cursor, opencode and github-copilot.

Optional setup:
- INSTALL_REA=1 starts REA interactive agent/MCP setup. Run from a trusted folder outside the project being analyzed; review every proposed configuration change.
- INSTALL_SCRAPLING=1 installs the basic Python parser package in the active Python environment. Browser fetcher extras are not installed.
- Taste has a host-specific installation flow and requires Playwright MCP for its browser-review workflow. Follow its upstream guide.

## Tool-by-tool validation

| Tool | Bootstrap path | Validation |
|---|---|---|
| Ponytail | Skills CLI; also supports copying upstream AGENTS.md / skill instructions | Ask the agent to review a small change and confirm it checks existing code and platform APIs before adding dependencies |
| REA | Optional interactive npx rea-agents setup | Run its readiness check for the selected agent and analysis engine; only inspect authorized software |
| Hallmark | Skills CLI | Run static design review; browser checks require Puppeteer/Chrome as documented upstream |
| Graphify | uv tool install graphifyy, then graphify install --platform | Map a small source directory and inspect whether the graph is accurate |
| Last30Days | Skills CLI | Query a narrow game-market topic and verify dated sources and links; do not enable credentialed providers without owner consent |
| Taste | Host-specific install plus Playwright MCP | Run against a local UI preview and inspect browser findings |
| Humanizer | Skills CLI | Review dialogue/UI copy and confirm meaning is preserved without invented claims |
| Scrapling | Optional Python install; browser extras separately | Fetch only a permitted public test page; check site terms, rate limits and network safety |
| Impeccable | npx impeccable install, then /impeccable init or $impeccable init | Run npx impeccable detect against source and review findings before CI gating |
| Diagram Design | Skills CLI | Generate a small architecture diagram and verify every node and edge against source |

## Security and compatibility

- Never put API keys, proxy credentials, GitHub tokens, signing keys or user data in this repository.
- Use upstream repositories and package documentation; review install commands before execution.
- Avoid global installs if a project needs pinned versions or has conflicting tool requirements.
- Keep optional browser tooling out of game runtime dependencies.
- Pin versions after a successful compatibility pass; bootstrap initially follows upstream current versions.
- Do not allow design tools to rewrite source or merge changes without review.
