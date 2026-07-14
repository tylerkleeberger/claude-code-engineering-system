#!/usr/bin/env bash
set -u

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
FILE_PATH=$(node -e 'let d="";process.stdin.on("data",c=>d+=c).on("end",()=>{try{const j=JSON.parse(d);process.stdout.write(j.tool_input?.file_path??j.tool_input?.path??"")}catch{}})')
[[ -z "$FILE_PATH" ]] && exit 0
[[ -f "$FILE_PATH" ]] || exit 0
[[ "$FILE_PATH" == *.md ]] || exit 0

node "$SCRIPT_DIR/check-links.mjs" "$FILE_PATH" || true
exit 0
