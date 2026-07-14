#!/usr/bin/env bash
set -u

INPUT=$(node -e 'let d="";process.stdin.on("data",c=>d+=c).on("end",()=>{try{const j=JSON.parse(d);process.stdout.write(j.tool_input?.command??"")}catch{}})')
[[ -z "$INPUT" ]] && exit 0

deny() {
  REASON="$1" node -e 'process.stdout.write(JSON.stringify({hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:process.env.REASON}}))'
  exit 0
}

if [[ "$INPUT" =~ git[[:space:]]+(commit|push)[^\n]*(--no-verify) ]]; then
  deny "Blocked --no-verify. Keep repository hooks enabled and fix the failing check."
fi

if [[ "$INPUT" =~ git[[:space:]]+push[^\n]*(--force|-f)([[:space:]]|$) ]] || \
   [[ "$INPUT" =~ git[[:space:]]+push[^\n]*--force-with-lease ]]; then
  deny "Force pushes are disabled by the engineering-system safety hook. Use a new commit or update the project policy deliberately."
fi

if [[ "$INPUT" =~ git[[:space:]]+reset[^\n]*--hard ]] || \
   [[ "$INPUT" =~ git[[:space:]]+clean[^\n]*-[^[:space:]]*f[^[:space:]]*d[^[:space:]]*x ]]; then
  deny "Destructive Git cleanup is blocked because it can erase uncommitted work. Preserve or explicitly remove files outside the agent session."
fi

if [[ "$INPUT" =~ git[[:space:]]+push ]]; then
  CURRENT_BRANCH=$(git branch --show-current 2>/dev/null || true)
  PROTECTED=$(node -e '
    const fs=require("fs");
    const defaults=["main","master","develop","staging"];
    try {
      const value=JSON.parse(fs.readFileSync(".claude/engineering-system.json","utf8")).protectedBranches;
      process.stdout.write((Array.isArray(value)?value:defaults).join("\n"));
    } catch { process.stdout.write(defaults.join("\n")); }
  ')

  while IFS= read -r branch; do
    [[ -z "$branch" ]] && continue
    if [[ "$CURRENT_BRANCH" == "$branch" ]] || [[ "$INPUT" =~ (^|[[:space:]/:])$branch([[:space:]]|$) ]]; then
      deny "Direct push to protected branch '${branch}' is blocked. Push a feature branch and merge through review."
    fi
  done <<< "$PROTECTED"
fi

exit 0
