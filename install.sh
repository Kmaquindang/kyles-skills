#!/usr/bin/env bash
# Link skills from this repo into your skills folder, so `git pull` keeps them up to date.
# Usage: ./install.sh            (all skills)
#        ./install.sh wimts      (just one)
# Other tools: SKILLS_DIR=/path/to/their/skills ./install.sh
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
dest="${SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$dest"

if [ $# -gt 0 ]; then
  skills="$*"
else
  skills=""
  for f in "$repo"/*/SKILL.md; do [ -f "$f" ] && skills="$skills $(basename "$(dirname "$f")")"; done
fi

for s in $skills; do
  if [ ! -f "$repo/$s/SKILL.md" ]; then echo "skip $s: no $s/SKILL.md in this repo"; continue; fi
  if [ -e "$dest/$s" ] && [ ! -L "$dest/$s" ]; then echo "skip $s: $dest/$s already exists (move it away to install)"; continue; fi
  ln -sfn "$repo/$s" "$dest/$s"
  echo "linked $s -> $dest/$s"
done
echo "Start a new session to use them."
