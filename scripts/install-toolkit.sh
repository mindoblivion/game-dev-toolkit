#!/usr/bin/env bash
set -euo pipefail

# Run from a checked-out game repository.
# Default: install portable skills into this project.
# SCOPE=global installs skills for the current user across projects.
# AGENT_PLATFORM=codex|claude-code|cursor|opencode|github-copilot selects one host.
# INSTALL_REA=1 opts into REA's interactive agent/MCP setup.
# INSTALL_SCRAPLING=1 installs the basic Scrapling parser package.

SCOPE="${SCOPE:-project}"
AGENT_PLATFORM="${AGENT_PLATFORM:-}"
INSTALL_REA="${INSTALL_REA:-0}"
INSTALL_SCRAPLING="${INSTALL_SCRAPLING:-0}"

command -v npx >/dev/null 2>&1 || { echo "Node.js/npm (npx) is required." >&2; exit 1; }

skill_args=()
if [[ "$SCOPE" == "global" ]]; then
  skill_args+=(--global)
elif [[ "$SCOPE" != "project" ]]; then
  echo "SCOPE must be project or global." >&2
  exit 2
fi
if [[ -n "$AGENT_PLATFORM" ]]; then skill_args+=(--agent "$AGENT_PLATFORM"); fi

install_skill() {
  echo
  echo "==> Installing $1"
  npx -y skills add "$1" "${skill_args[@]}"
}

install_skill "DietrichGebert/ponytail"
install_skill "nutlope/hallmark"
install_skill "mvanhorn/last30days-skill"
install_skill "blader/humanizer"
install_skill "cathrynlavery/diagram-design"

echo
echo "==> Installing Impeccable"
npx -y impeccable install

echo
echo "==> Installing Graphify CLI"
if command -v uv >/dev/null 2>&1; then
  uv tool install graphifyy
elif command -v pipx >/dev/null 2>&1; then
  pipx install graphifyy
else
  echo "Graphify skipped: install uv or pipx, then run uv tool install graphifyy." >&2
fi
if command -v graphify >/dev/null 2>&1; then
  if [[ -n "$AGENT_PLATFORM" ]]; then
    graphify install --platform "$AGENT_PLATFORM"
  else
    echo "Graphify CLI installed. Configure it with: graphify install --platform <platform>"
  fi
fi

if [[ "$INSTALL_REA" == "1" ]]; then
  echo
  echo "==> Starting REA interactive setup"
  npx -y rea-agents setup
else
  echo "REA skipped. Opt in with INSTALL_REA=1 from a trusted folder outside the target project."
fi

if [[ "$INSTALL_SCRAPLING" == "1" ]]; then
  command -v python3 >/dev/null 2>&1 || { echo "python3 is required for Scrapling." >&2; exit 1; }
  python3 -m pip install scrapling
else
  echo "Scrapling runtime skipped. Opt in with INSTALL_SCRAPLING=1; browser extras remain separate."
fi

cat <<'EOF'

Manual host-specific setup:
- Taste: follow https://github.com/senlindesign/taste-skill#installation and install Playwright MCP only on a supported host.
- REA: interactive setup can modify agent MCP configuration; review its prompts.
- Scrapling browser fetchers need optional dependencies and browser installation.
- Review upstream licenses and package documentation before distribution.

Restart the coding agent after installation.
Run Impeccable initialization in the agent: /impeccable init
For Codex: $impeccable init

This script runs in a developer workspace. It does not install tools on GitHub or on a phone.
EOF
