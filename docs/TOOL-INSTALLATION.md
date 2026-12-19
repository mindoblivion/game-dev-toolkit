# Tool installation guide

## Default: Codex

The toolkit bootstrap now targets **Codex** by default and installs portable skills at project scope. ChatGPT can coordinate work and use the connected GitHub integration; Codex is the hands-on coding agent operating in the developer workspace. They are complementary, not the same runtime.

From a checked-out game repository, run:

    bash /path/to/game-dev-toolkit/scripts/install-toolkit.sh

The script defaults to `AGENT_PLATFORM=codex` and `SCOPE=project`. To install skills globally for the current user across projects:

    SCOPE=global bash /path/to/game-dev-toolkit/scripts/install-toolkit.sh

To override the agent target, set `AGENT_PLATFORM` to a platform identifier supported by the installed Skills CLI.

## What the bootstrap installs

- Ponytail, Hallmark, Last30Days, Humanizer and Diagram Design through the Skills CLI, targeting Codex.
- Impeccable using its upstream installer; initialize inside Codex with `$impeccable init`.
- Graphify CLI using `uv tool install graphifyy` (or pipx fallback), then `graphify install --platform codex`.

## Optional setup

- `INSTALL_REA=1` starts REA's interactive agent/MCP setup. Run from a trusted folder outside the project being analyzed; review proposed configuration changes.
- `INSTALL_SCRAPLING=1` installs the basic Scrapling parser package in the active Python environment. Browser fetcher extras are not installed.
- Taste has a host-specific installation flow and requires Playwright MCP for its browser-review workflow. Follow its upstream guide: https://github.com/senlindesign/taste-skill#installation.

## Tool-by-tool validation

| Tool | Bootstrap path | Validation |
|---|---|---|
| Ponytail | Skills CLI for Codex; also supports copying upstream AGENTS.md / skill instructions | Ask Codex to review a small change and confirm it checks existing code and platform APIs before adding dependencies |
| REA | Optional interactive `npx rea-agents setup` | Run its readiness check for Codex and the selected analysis engine; inspect only authorized software |
| Hallmark | Skills CLI | Run static design review; browser checks require Puppeteer/Chrome as documented upstream |
| Graphify | `uv tool install graphifyy`, then `graphify install --platform codex` | Map a small source directory and inspect whether the graph is accurate |
| Last30Days | Skills CLI | Query a narrow game-market topic and verify dated sources and links; do not enable credentialed providers without owner consent |
| Taste | Host-specific install plus Playwright MCP | Run against a local UI preview and inspect browser findings |
| Humanizer | Skills CLI | Review dialogue/UI copy and confirm meaning is preserved without invented claims |
| Scrapling | Optional Python install; browser extras separately | Fetch only a permitted public test page; check site terms, rate limits and network safety |
| Impeccable | `npx impeccable install`, then `$impeccable init` in Codex | Run `npx impeccable detect` against source and review findings before CI gating |
| Diagram Design | Skills CLI | Generate a small architecture diagram and verify every node and edge against source |

## Security and compatibility

- Never put API keys, proxy credentials, GitHub tokens, signing keys or user data in this repository.
- Use upstream repositories and package documentation; review install commands before execution.
- Avoid global installs if a project needs pinned versions or has conflicting tool requirements.
- Keep optional browser tooling out of game runtime dependencies.
- Pin versions after a successful compatibility pass; bootstrap initially follows upstream current versions.
- Do not allow design tools to rewrite source or merge changes without review.

## Execution boundary

This repository stores the bootstrap and instructions. GitHub cannot execute the installer on the user's workstation or configure the local Codex app. Run it from the actual developer workspace, then restart Codex and verify each tool there.
