#!/usr/bin/env bash
set -euo pipefail

MARKETPLACE="tylerkleeberger/claude-code-engineering-system"
MARKETPLACE_NAME="tyler-kleeberger-engineering"
PLUGIN="engineering-system@${MARKETPLACE_NAME}"
DRY_RUN=false

usage() {
  printf '%s\n' "Usage: ./install.sh [--dry-run]" "" \
    "Adds the public marketplace and enables the engineering-system plugin at project scope."
}

for argument in "$@"; do
  case "$argument" in
    --dry-run) DRY_RUN=true ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown argument: %s\n' "$argument" >&2; usage >&2; exit 2 ;;
  esac
done

if ! command -v claude >/dev/null 2>&1; then
  printf '%s\n' "Claude Code CLI is required: https://docs.anthropic.com/en/docs/claude-code" >&2
  exit 1
fi

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  printf '%s\n' "Run this installer from the Git repository that should share the plugin configuration." >&2
  exit 1
fi

run() {
  printf '+ '
  printf '%q ' "$@"
  printf '\n'
  if [[ "$DRY_RUN" == "false" ]]; then
    "$@"
  fi
}

run claude plugin marketplace add "$MARKETPLACE" --scope project
run claude plugin install "$PLUGIN" --scope project

if [[ "$DRY_RUN" == "true" ]]; then
  printf '%s\n' "Dry run complete; no configuration changed."
else
  printf '%s\n' "Installed ${PLUGIN} at project scope." \
    "Restart Claude Code, then run /engineering-system:start-session."
fi
