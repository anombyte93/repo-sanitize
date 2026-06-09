#!/usr/bin/env bash
# repo-sanitize installer — one command, any agent.
#   curl -fsSL https://raw.githubusercontent.com/anombyte93/repo-sanitize/main/install.sh | bash
#
# Clones the repo and symlinks the skill into the neutral ~/.agents/skills hub
# (discovered natively by Codex/Gemini/etc.). For Claude Code, also works via the
# plugin marketplace (see README). Idempotent; never deletes anything.
set -euo pipefail

REPO="${REPO_SANITIZE_REPO:-https://github.com/anombyte93/repo-sanitize.git}"
DEST="${REPO_SANITIZE_HOME:-$HOME/.local/share/repo-sanitize}"
HUB="$HOME/.agents/skills"
SKILL_SRC="$DEST/skills/repo-sanitize"

command -v git >/dev/null 2>&1 || { echo "error: git is required" >&2; exit 1; }

if [ -d "$DEST/.git" ]; then
  echo "Updating existing install at $DEST ..."
  git -C "$DEST" pull --ff-only --quiet
else
  echo "Cloning into $DEST ..."
  rm -rf "$DEST"
  git clone --depth 1 --quiet "$REPO" "$DEST"
fi

mkdir -p "$HUB"
ln -sfn "$SKILL_SRC" "$HUB/repo-sanitize"
echo "Linked skill -> $HUB/repo-sanitize"

# Smoke test: the skill file must be present and readable.
if [ -f "$SKILL_SRC/SKILL.md" ]; then
  echo "Verified: $SKILL_SRC/SKILL.md present."
else
  echo "error: SKILL.md missing after install" >&2
  exit 1
fi

echo
echo "Installed. Restart your agent to discover the 'repo-sanitize' skill."
echo "Docs: $DEST/README.md"
