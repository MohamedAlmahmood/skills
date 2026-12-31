#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGETS=(
  "$HOME/.agents/skills"
  "$HOME/.claude/skills"
  "$HOME/.codex/skills"
  "$HOME/.gemini/config/skills"
)

for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
done

for skill_dir in "$REPO_DIR"/skills/*; do
  [ -d "$skill_dir" ] || continue
  [ -f "$skill_dir/SKILL.md" ] || continue
  name="$(basename "$skill_dir")"
  for target in "${TARGETS[@]}"; do
    ln -sfn "$skill_dir" "$target/$name"
  done
  echo "Linked $name -> Codex, Claude, and Antigravity"
done
