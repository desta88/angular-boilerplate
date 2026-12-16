#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILL_NAME="angular-clean-boilerplate"
SKILL_DIR="$REPO_ROOT/skills/$SKILL_NAME"

if [ ! -f "$SKILL_DIR/SKILL.md" ]; then
  echo "Error: $SKILL_DIR/SKILL.md tidak ditemukan."
  exit 1
fi

echo "Installing $SKILL_NAME across all AI agents..."

AGENT_SKILL_DIRS=(
  "$HOME/.claude/skills/$SKILL_NAME"
  "$HOME/.cursor/skills/$SKILL_NAME"
  "$HOME/.roo/skills/$SKILL_NAME"
  "$HOME/.codeium/windsurf/skills/$SKILL_NAME"
  "$HOME/.gemini/antigravity/skills/$SKILL_NAME"
  "$HOME/.codex/skills/$SKILL_NAME"
  "$HOME/.copilot/skills/$SKILL_NAME"
)

for dest in "${AGENT_SKILL_DIRS[@]}"; do
  mkdir -p "$dest"
  cp -R "$SKILL_DIR/"* "$dest/"
  echo "[OK] Installed -> $dest"
done

echo "DONE! Skill aktif di Claude Code, Cursor, Roo Code, Windsurf, Gemini/Antigravity, Codex, dan Copilot."
