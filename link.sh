#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
instructions="$SCRIPT_DIR/global-agents.md"
if [ ! -f "$instructions" ]; then
  echo "Missing instruction file: $instructions" >&2
  exit 1
fi

SKILLS_DIR="$SCRIPT_DIR/skills"
TARGETS=(
  "$HOME/.gemini/config/skills"
  "$HOME/.claude/skills"
  "$HOME/.codex/skills"
)

for target_root in "${TARGETS[@]}"; do
  mkdir -p "$target_root"
  for skill_path in "$SKILLS_DIR"/*/; do
    [ -f "${skill_path}SKILL.md" ] || continue
    skill_name="$(basename "$skill_path")"
    src="${skill_path%/}"
    dst="$target_root/$skill_name"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
      echo "Warning: skipping $dst (existing real directory; remove manually to link)" >&2
      continue
    fi
    ln -sfn "$src" "$dst"
    echo "Linked $dst -> $src"
  done
done

for dst in "$HOME/.codex/AGENTS.md" "$HOME/.claude/CLAUDE.md" "$HOME/.gemini/AGENTS.md"; do
  if [ -L "$dst" ] && [ "$dst" -ef "$instructions" ]; then
    continue
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    echo "Warning: skipping $dst (review and move it aside before linking)" >&2
    continue
  fi
  ln -s "$instructions" "$dst"
  echo "Linked $dst -> $instructions"
done
