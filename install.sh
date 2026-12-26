#!/usr/bin/env bash
# Links RAD-stack into Claude Code, Codex and Antigravity. Safe to run again.
# It never overwrites a file or skill that it did not create.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd -P)"
PSTACK_VERSION=1.0.2
BEGIN='<!-- rad-stack:begin (managed by install.sh, do not edit) -->'
END='<!-- rad-stack:end -->'
DRY=0 CHECK=0 PSTACK=1 PROBLEMS=0

usage() {
  cat <<'H'
Usage: ./install.sh [--dry-run] [--check] [--no-pstack]
  --dry-run    show each change and make none
  --check      report what is missing or out of date
  --no-pstack  do not install pstack
H
}
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY=1 ;;
    --check) CHECK=1 ;;
    --no-pstack) PSTACK=0 ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done

ok()   { printf '  ok    %s\n' "$1"; }
bad()  { printf '  FIX   %s\n' "$1"; PROBLEMS=$((PROBLEMS + 1)); }
did()  { printf '  %s  %s\n' "$([ "$DRY" = 1 ] && echo would || echo 'done ')" "$1"; }
has()  { command -v "$1" >/dev/null 2>&1; }

# link SOURCE TARGET
link() {
  if [ -L "$2" ] && [ "$(readlink "$2")" = "$1" ]; then
    [ "$CHECK" = 0 ] || ok "$2"
  elif [ -e "$2" ] || [ -L "$2" ]; then
    bad "$2 already exists and is not from this repo. Move it, then run this again."
  elif [ "$CHECK" = 1 ]; then
    bad "$2 is missing. Run ./install.sh"
  else
    [ "$DRY" = 1 ] || { mkdir -p "$(dirname "$2")"; ln -s "$1" "$2"; }
    did "link $2"
  fi
}

# block CONTENT_FILE TARGET: keep CONTENT between markers, leave other text alone
block() {
  local new target="$2" has_begin=0 has_end=0
  new="$(mktemp)"
  if [ -f "$target" ]; then
    if grep -qxF "$BEGIN" "$target"; then has_begin=1; fi
    if grep -qxF "$END" "$target"; then has_end=1; fi
    if [ "$has_begin" != "$has_end" ]; then
      bad "$target has a damaged rad-stack block. Repair the markers by hand."
      rm -f "$new"; return
    fi
    awk -v b="$BEGIN" -v e="$END" '$0==b{skip=1} !skip{print} $0==e{skip=0}' "$target" > "$new"
  fi
  # Remove trailing blank lines so that repeated runs give the same file.
  awk '{l[NR]=$0} NF{last=NR} END{for(i=1;i<=last;i++) print l[i]}' "$new" > "$new.t"
  mv "$new.t" "$new"
  [ ! -s "$new" ] || echo >> "$new"
  { echo "$BEGIN"; cat "$1"; echo "$END"; } >> "$new"
  if [ -f "$target" ] && cmp -s "$new" "$target"; then
    [ "$CHECK" = 0 ] || ok "$target"
  elif [ "$CHECK" = 1 ]; then
    bad "$target is missing or out of date. Run ./install.sh"
  else
    if [ "$DRY" = 0 ]; then
      mkdir -p "$(dirname "$target")"
      if [ -f "$target" ] && [ "$has_begin" = 0 ]; then
        cp -p "$target" "$target.before-rad-stack"
      fi
      cat "$new" > "$target"
    fi
    did "update $target"
  fi
  rm -f "$new"
}

link_skills() {
  local dir
  for dir in "$ROOT"/skills/*/ "$ROOT"/vendor/tstack/skills/*/; do
    dir="${dir%/}"
    link "$dir" "$1/$(basename "$dir")"
  done
}

# pstack_step INSTALLED(0/1) LABEL COMMAND...: one command, given as a function name
pstack_step() {
  local installed="$1" label="$2"; shift 2
  if [ "$installed" = 1 ]; then
    [ "$CHECK" = 0 ] || ok "pstack in $label"
  elif [ "$CHECK" = 1 ]; then
    bad "pstack is not installed in $label. Run ./install.sh"
  elif [ "$DRY" = 1 ]; then
    did "install pstack in $label"
  elif "$@"; then
    did "install pstack in $label"
  else
    bad "pstack did not install in $label. The rest of RAD-stack still works."
  fi
}
pstack_claude() {
  claude plugin marketplace add michael-denyer/pstack-claude &&
    claude plugin install pstack@pstack-claude
}
pstack_codex() {
  codex plugin marketplace add michael-denyer/pstack-claude &&
    codex plugin add pstack@pstack-claude
}
pstack_agy() {
  if ! has npx; then echo "  Node 20 or later is necessary for pstack in Antigravity."; return 1; fi
  npx -y "open-pstack@$PSTACK_VERSION" --only agy --yes
}
yes_if() { if "$@" >/dev/null 2>&1; then echo 1; else echo 0; fi; }

FOUND=0

if has claude; then
  FOUND=1; HOME_C="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
  echo "Claude Code"
  line="$(mktemp)"; echo "@$ROOT/claude/CLAUDE.md" > "$line"
  if [ "$PSTACK" = 1 ]; then echo "@$HOME_C/pstack-models.md" >> "$line"; fi
  block "$line" "$HOME_C/CLAUDE.md"; rm -f "$line"
  link_skills "$HOME_C/skills"
  if [ "$PSTACK" = 1 ]; then
    link "$ROOT/pstack/claude.md" "$HOME_C/pstack-models.md"
    pstack_step "$(yes_if grep -q '"pstack@pstack-claude"' "$HOME_C/plugins/installed_plugins.json")" "Claude Code" pstack_claude
  fi
fi

if has codex; then
  FOUND=1; HOME_X="${CODEX_HOME:-$HOME/.codex}"
  echo "Codex"
  block "$ROOT/AGENTS.md" "$HOME_X/AGENTS.md"
  link_skills "$HOME/.agents/skills"
  if [ -s "$HOME_X/AGENTS.override.md" ]; then
    bad "$HOME_X/AGENTS.override.md hides AGENTS.md from Codex."
  fi
  if [ "$PSTACK" = 1 ]; then
    link "$ROOT/pstack/other.md" "$HOME_X/pstack-models.md"
    pstack_step "$(yes_if grep -qF 'pstack@pstack-claude' "$HOME_X/config.toml")" "Codex" pstack_codex
  fi
fi

if has agy; then
  FOUND=1
  echo "Antigravity"
  block "$ROOT/AGENTS.md" "$HOME/.gemini/AGENTS.md"
  link_skills "$HOME/.gemini/config/skills"
  if [ "$PSTACK" = 1 ]; then
    link "$ROOT/pstack/other.md" "$HOME/.gemini/config/pstack-models.md"
    pstack_step "$(yes_if test -d "$HOME/.gemini/config/plugins/pstack")" "Antigravity" pstack_agy
  fi
fi

echo "Tools"
if [ "$FOUND" = 0 ]; then bad "No agent found. Install Claude Code, Codex or Antigravity first."; fi
if has gh; then
  if gh auth status >/dev/null 2>&1; then ok "gh is signed in"; else bad "gh is not signed in. Run: gh auth login"; fi
else
  bad "gh is missing. Install it from https://cli.github.com"
fi
if has python3; then ok "python3"; else bad "python3 is missing. babysit-pr and asd-ste100 use it."; fi

echo
if [ "$PROBLEMS" -gt 0 ]; then echo "$PROBLEMS item(s) need attention."; exit 1; fi
if [ "$DRY" = 1 ]; then echo "Dry run complete. Nothing changed."; else echo "All good. Start a new agent session to load the changes."; fi
