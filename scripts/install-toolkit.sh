#!/usr/bin/env bash
set -euo pipefail

# Run from a checked-out game repository.
# Default: install portable skills into this project for Codex.
# SCOPE=global installs skills for the current user across projects.
# AGENT_PLATFORM can override the default codex target.
# INSTALL_REA=1 opts into REA's interactive agent/MCP setup.
# INSTALL_SCRAPLING=1 installs the basic Scrapling parser package.

SCOPE="${SCOPE:-project}"
AGENT_PLATFORM="${AGENT_PLATFORM:-codex}"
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
  echo "==> Installing $1 for $AGENT_PLATFORM"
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
  graphify install --platform "$AGENT_PLATFORM"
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

cat <<EOF

Codex is the default target. Portable skills are installed at project scope.
Restart Codex after installation.
Run Impeccable initialization in Codex with: \$impeccable init

Optional global installation:
  SCOPE=global bash $0

This script runs in a developer workspace. It does not install tools on GitHub or on a phone.
EOF
