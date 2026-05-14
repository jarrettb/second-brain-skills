#!/usr/bin/env bash
# Install Second Brain skills as Claude Code slash commands

set -e

SKILLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"
GLOBAL_COMMANDS="$HOME/.claude/commands"
PROJECT_COMMANDS=".claude/commands"

usage() {
  echo "Usage: $0 [--global | --project | --list]"
  echo ""
  echo "  --global   Install to ~/.claude/commands/ (available in all projects)"
  echo "  --project  Install to .claude/commands/ in the current directory"
  echo "  --list     List available skills without installing"
  echo ""
  echo "Default (no flag): interactive prompt"
}

list_skills() {
  echo ""
  echo "Available skills:"
  for f in "$SKILLS_DIR"/*.md; do
    name=$(basename "$f" .md)
    desc=$(grep -m1 '^description:' "$f" | sed 's/^description: //' | cut -c1-80)
    printf "  /%-20s %s\n" "$name" "$desc"
  done
  echo ""
}

install_to() {
  local target="$1"
  mkdir -p "$target"
  local count=0
  for f in "$SKILLS_DIR"/*.md; do
    name=$(basename "$f")
    cp "$f" "$target/$name"
    echo "  ✓ $name → $target/$name"
    ((count++))
  done
  echo ""
  echo "Installed $count skill(s) to $target"
  echo "Restart Claude Code and type /research-report to verify."
}

if [[ "$1" == "--list" ]]; then
  list_skills
  exit 0
fi

if [[ "$1" == "--global" ]]; then
  echo "Installing to global commands: $GLOBAL_COMMANDS"
  install_to "$GLOBAL_COMMANDS"
  exit 0
fi

if [[ "$1" == "--project" ]]; then
  echo "Installing to project commands: $PROJECT_COMMANDS"
  install_to "$PROJECT_COMMANDS"
  exit 0
fi

if [[ "$1" == "--help" || "$1" == "-h" ]]; then
  usage
  exit 0
fi

# Interactive
list_skills
echo "Install where?"
echo "  [1] Global — ~/.claude/commands/ (all projects)"
echo "  [2] Project — .claude/commands/ (this directory only)"
echo "  [3] Cancel"
echo ""
read -rp "Choice [1/2/3]: " choice

case "$choice" in
  1) install_to "$GLOBAL_COMMANDS" ;;
  2) install_to "$PROJECT_COMMANDS" ;;
  3) echo "Cancelled." ;;
  *) echo "Invalid choice. Run $0 --help for usage." && exit 1 ;;
esac
