#!/usr/bin/env bash
set -euo pipefail

MARKETPLACE="tylerkleeberger/claude-code-engineering-system"
MARKETPLACE_NAME="tyler-kleeberger-engineering"
PLUGIN="all"
DRY_RUN=false

usage() {
  printf '%s\n' "Usage: ./install.sh [--dry-run] [--plugin NAME]" "" \
    "NAME: engineering-system | review-swarm | research-intelligence | all (default)" "" \
    "Adds the public marketplace and enables the selected plugin(s) at project scope."
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=true; shift ;;
    --plugin)
      [[ $# -ge 2 ]] || { printf '%s\n' "--plugin requires a name." >&2; exit 2; }
      PLUGIN="$2"
      shift 2
      ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown argument: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
done

case "$PLUGIN" in
  engineering-system|review-swarm|research-intelligence|all) ;;
  *) printf 'Unknown plugin: %s\n' "$PLUGIN" >&2; usage >&2; exit 2 ;;
esac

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

if [[ "$PLUGIN" == "all" ]]; then
  PLUGINS=(engineering-system review-swarm research-intelligence)
else
  PLUGINS=("$PLUGIN")
fi

for plugin in "${PLUGINS[@]}"; do
  run claude plugin install "${plugin}@${MARKETPLACE_NAME}" --scope project
done

if [[ "$DRY_RUN" == "true" ]]; then
  printf '%s\n' "Dry run complete; no configuration changed."
else
  printf '%s\n' "Installed ${PLUGIN} selection at project scope." \
    "Restart Claude Code, then run /engineering-system:start-session, /review-swarm:review-change, or /research-intelligence:run-intelligence-review."
fi
