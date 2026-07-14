#!/usr/bin/env bash
set -u

EVENT=$(node -e 'let d="";process.stdin.on("data",c=>d+=c).on("end",()=>{try{const j=JSON.parse(d);process.stdout.write(j.tool_input?.file_path??j.tool_input?.path??"")}catch{}})')
[[ -z "$EVENT" ]] && exit 0

CONFIG_OUTPUT=$(node -e '
  const fs=require("fs");
  const defaults={requirePlan:false,planPath:"docs/plan.md",sourceExtensions:["ts","tsx","js","jsx","py","go","rs","java"]};
  try {
    const value=JSON.parse(fs.readFileSync(".claude/engineering-system.json","utf8"));
    const config={...defaults,...value};
    process.stdout.write([config.requirePlan?"true":"false",config.planPath,(Array.isArray(config.sourceExtensions)?config.sourceExtensions:defaults.sourceExtensions).join("|")].join("\n"));
  } catch (error) {
    if (fs.existsSync(".claude/engineering-system.json")) process.stderr.write(`engineering-system: invalid config; plan enforcement skipped (${error.message})\n`);
    process.stdout.write(["false",defaults.planPath,defaults.sourceExtensions.join("|")].join("\n"));
  }
')

REQUIRE_PLAN=$(sed -n '1p' <<< "$CONFIG_OUTPUT")
PLAN_FILE=${CLAUDE_PLAN_FILE:-$(sed -n '2p' <<< "$CONFIG_OUTPUT")}
EXTENSIONS=$(sed -n '3p' <<< "$CONFIG_OUTPUT")

[[ "$REQUIRE_PLAN" != "true" ]] && exit 0
[[ "$EVENT" == "$PLAN_FILE" ]] && exit 0
[[ "$EVENT" =~ (^|/)(docs?|test|tests|spec|specs|fixtures?)/ ]] && exit 0
[[ "$EVENT" =~ (\.test\.|\.spec\.|AGENTS\.md$|CLAUDE\.md$|README\.md$) ]] && exit 0

EXTENSION=${EVENT##*.}
if ! [[ "$EXTENSION" =~ ^(${EXTENSIONS})$ ]]; then
  exit 0
fi

deny() {
  REASON="$1" node -e 'process.stdout.write(JSON.stringify({hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:process.env.REASON}}))'
  exit 0
}

if [[ ! -f "$PLAN_FILE" ]]; then
  deny "Source writes require an approved plan. Create ${PLAN_FILE} with /engineering-system:plan, then review it before implementation."
fi

if grep -qE '^STATUS:[[:space:]]*PENDING' "$PLAN_FILE" 2>/dev/null; then
  deny "${PLAN_FILE} is still pending. Resolve plan-review findings and change the status to APPROVED before implementation."
fi

exit 0
