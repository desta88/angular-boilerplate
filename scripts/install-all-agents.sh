#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILL_NAME="angular-boilerplate"

if [ ! -f "$REPO_ROOT/SKILL.md" ]; then
  echo "Error: $REPO_ROOT/SKILL.md tidak ditemukan."
  exit 1
fi

echo "Installing $SKILL_NAME (Angular 19-22+) across all AI agents..."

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
  mkdir -p "$dest/references"
  cp "$REPO_ROOT/SKILL.md" "$dest/SKILL.md"
  cp -R "$REPO_ROOT/references/"* "$dest/references/"
  echo "[OK] Installed -> $dest"
done

# Auto-check & install companion skill: googlechrome/modern-web-guidance
if [ -d "$HOME/.claude/skills/modern-web-guidance" ] || [ -d "$HOME/.agents/skills/modern-web-guidance" ] || [ -d ".tessl" ]; then
  echo "[SKIP] Companion skill modern-web-guidance sudah terpasang atau dikelola workspace."
elif command -v npx >/dev/null 2>&1; then
  echo "[INFO] Memasang companion skill googlechrome/modern-web-guidance..."
  npx -y skills add googlechrome/modern-web-guidance -g -y || true
fi

echo "DONE! Skill $SKILL_NAME aktif di semua AI agent."
