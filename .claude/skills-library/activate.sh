#!/usr/bin/env bash
# Promote a skill from the library into .claude/skills/ so Claude Code loads it.
set -euo pipefail

LIB="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS="$(dirname "$LIB")/skills"

usage() {
  cat <<'EOF'
Usage:
  activate.sh <skill>...      activate one or more skills
  activate.sh --off <skill>...  deactivate (removes from .claude/skills/)
  activate.sh --list          list active skills
  activate.sh --available     list everything in the library

Keep 5-6 active at a time; more than that makes auto-triggering unreliable.
EOF
}

find_skill() {
  local name="$1" dir
  for dir in "$LIB"/*/"$name"; do
    [ -f "$dir/SKILL.md" ] && { printf '%s\n' "$dir"; return 0; }
  done
  return 1
}

[ $# -gt 0 ] || { usage; exit 1; }

case "$1" in
  -h|--help)
    usage; exit 0 ;;
  --list)
    if [ -d "$SKILLS" ]; then
      find "$SKILLS" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort
    fi
    exit 0 ;;
  --available)
    find "$LIB" -mindepth 3 -maxdepth 3 -name SKILL.md -printf '%h\n' \
      | sed "s|^$LIB/||" | sort
    exit 0 ;;
  --off)
    shift
    [ $# -gt 0 ] || { echo "--off needs a skill name" >&2; exit 1; }
    for name in "$@"; do
      if [ -d "$SKILLS/$name" ]; then
        rm -rf "${SKILLS:?}/$name"
        echo "deactivated $name"
      else
        echo "$name is not active" >&2
      fi
    done
    exit 0 ;;
esac

mkdir -p "$SKILLS"
for name in "$@"; do
  if ! src="$(find_skill "$name")"; then
    echo "no skill named '$name' in the library (try --available)" >&2
    exit 1
  fi
  if [ -e "$SKILLS/$name" ]; then
    echo "$name is already active, skipping" >&2
    continue
  fi
  cp -r "$src" "$SKILLS/$name"
  echo "activated $name  (from ${src#"$LIB"/})"
done

active=$(find "$SKILLS" -mindepth 1 -maxdepth 1 -type d | wc -l)
echo "$active skill(s) now active in .claude/skills/"
[ "$active" -le 8 ] || echo "heads up: that is a lot of active skills; triggering gets fuzzy past ~6"
