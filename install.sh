#!/usr/bin/env bash
# Copies all skills into ~/.claude/skills for Claude Code.
set -euo pipefail
DEST="${HOME}/.claude/skills"
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
mkdir -p "$DEST"
for d in "$SRC"/*/; do
  name="$(basename "$d")"
  cp -r "$d" "$DEST/$name"
  echo "Installed $name"
done
echo "Done. Restart Claude Code to load the skills."
