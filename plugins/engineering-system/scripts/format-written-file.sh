#!/usr/bin/env bash
set -u

FILE_PATH=$(node -e 'let d="";process.stdin.on("data",c=>d+=c).on("end",()=>{try{const j=JSON.parse(d);process.stdout.write(j.tool_input?.file_path??j.tool_input?.path??"")}catch{}})')
[[ -z "$FILE_PATH" ]] && exit 0
[[ -f "$FILE_PATH" ]] || exit 0

ROOT=$(git rev-parse --show-toplevel 2>/dev/null || true)
[[ -z "$ROOT" ]] && exit 0

SAFE_PATH=$(ROOT="$ROOT" FILE_PATH="$FILE_PATH" node -e '
  const path=require("path"); const fs=require("fs");
  const root=fs.realpathSync(process.env.ROOT); const file=fs.realpathSync(process.env.FILE_PATH);
  if (file===root || file.startsWith(root+path.sep)) process.stdout.write(file);
' 2>/dev/null || true)
[[ -z "$SAFE_PATH" ]] && exit 0
[[ "$SAFE_PATH" == *node_modules* ]] && exit 0

case "$SAFE_PATH" in
  *.js|*.jsx|*.ts|*.tsx|*.json|*.css|*.scss|*.html|*.md|*.yaml|*.yml)
    if [[ -x node_modules/.bin/prettier ]] && \
       { compgen -G '.prettier*' >/dev/null || [[ -f prettier.config.js ]] || [[ -f prettier.config.mjs ]]; }; then
      node_modules/.bin/prettier --write "$SAFE_PATH" >/dev/null 2>&1 || true
    fi
    ;;
  *.py)
    if command -v ruff >/dev/null 2>&1 && [[ -f pyproject.toml ]]; then
      ruff format "$SAFE_PATH" >/dev/null 2>&1 || true
    fi
    ;;
  *.go)
    command -v gofmt >/dev/null 2>&1 && gofmt -w "$SAFE_PATH" 2>/dev/null || true
    ;;
esac

exit 0
