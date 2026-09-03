#!/usr/bin/env bash
# Link this skill into ~/.claude/skills so Claude Code picks it up.
# Prefer `/plugin marketplace add adulsaa-q/housemark` inside Claude Code;
# this script exists for machines where you'd rather track a git clone directly.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/housemark"

mkdir -p "$(dirname "$DEST")"

if [ -L "$DEST" ]; then
  rm "$DEST"
elif [ -e "$DEST" ]; then
  BACKUP="$DEST.backup.$(date +%Y%m%d%H%M%S)"
  echo "Existing $DEST is not a symlink; moving it to $BACKUP"
  mv "$DEST" "$BACKUP"
fi

ln -s "$REPO/skills/housemark" "$DEST"
echo "Linked $DEST -> $REPO/skills/housemark"
echo "Restart Claude Code (or run /doctor) to pick it up."
