#!/usr/bin/env bash
# Install Unknown Skill into an agent's skills directory.
#
# Usage:
#   ./install.sh                          # -> ~/.claude/skills/unknown-skill (copy)
#   ./install.sh --link                   # symlink instead of copy
#   ./install.sh --target ~/.cursor/skills
#   ./install.sh --name osint
#   ./install.sh --force                  # replace existing install
#
# SECURITY: this script copies a directory tree. It does not fetch or execute
# anything from the network, and it does not run post-install hooks.

set -euo pipefail

TARGET="${HOME}/.claude/skills"
NAME="unknown-skill"
MODE="copy"
FORCE=0

while [ $# -gt 0 ]; do
  case "$1" in
    --target) TARGET="${2:?--target needs a path}"; shift 2 ;;
    --target=*) TARGET="${1#*=}"; shift ;;
    --name) NAME="${2:?--name needs a value}"; shift 2 ;;
    --name=*) NAME="${1#*=}"; shift ;;
    --link) MODE="link"; shift ;;
    --copy) MODE="copy"; shift ;;
    --force) FORCE=1; shift ;;
    -h|--help)
      sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'
      exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

# Resolve the directory this script lives in
SOURCE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ ! -f "$SOURCE/SKILL.md" ]; then
  echo "ERROR: SKILL.md not found in $SOURCE — run this from the skill root." >&2
  exit 1
fi

DEST="${TARGET}/${NAME}"

echo "Unknown Skill installer"
echo "  source: $SOURCE"
echo "  target: $DEST"
echo ""

if [ -e "$DEST" ] || [ -L "$DEST" ]; then
  if [ "$FORCE" -ne 1 ]; then
    echo "ERROR: destination exists. Re-run with --force to replace it." >&2
    exit 1
  fi
  echo "Removing existing installation..."
  rm -rf -- "$DEST"
fi

mkdir -p "$TARGET"

if [ "$MODE" = "link" ]; then
  echo "Linking..."
  ln -s "$SOURCE" "$DEST"
else
  echo "Copying..."
  cp -R "$SOURCE" "$DEST"
  rm -rf -- "$DEST/.git"
fi

# ---- verification ------------------------------------------------------------
echo ""
echo "Verifying installation:"
FAILED=0
check() {
  if [ -e "$DEST/$1" ]; then
    printf '  [ok]   %s\n' "$2"
  else
    printf '  [MISS] %s\n' "$2"
    FAILED=$((FAILED + 1))
  fi
}
check "SKILL.md"                         "SKILL.md"
check "system-prompt.md"                 "system-prompt.md"
check "knowledge/pivot-playbooks"        "pivot playbooks"
check "templates/reports"                "report templates"
check "tools/free-tools.yaml"            "free tool registry"
check "ethics/legal-frameworks.md"       "ethics"
check "skills/investigate-anything"      "router skill"

echo ""
if [ "$FAILED" -eq 0 ]; then
  echo "Installed to: $DEST"
  echo ""
  echo "Next:"
  echo "  1. Restart your agent."
  echo "  2. Optional: bash scripts/diagnose.sh"
  echo "  3. Ask: \"Investigate example.com using unknown-skill methodology, passive only.\""
else
  echo "WARNING: $FAILED verification check(s) failed." >&2
  exit 1
fi