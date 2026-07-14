---
name: start-session
description: Reconstruct repository state at the start of engineering work. Use before planning, implementing, reviewing, or resuming a task in an existing codebase.
---

# Start session

Build a briefing from durable repository state. Do not rely on memory from a prior chat.

## Read first

1. Find and read the nearest `AGENTS.md`, `CLAUDE.md`, and README.
2. Read continuity files if present: `PROGRESS.md`, `docs/plan.md`, active specs, and decision records.
3. Read the package manifest or build definition to discover the stack and project-native commands.
4. Inspect the current branch, worktree status, recent commits, and open pull request if available.

Do not create missing continuity files during orientation. Report the gap and recommend the smallest next
artifact.

## Safety checks

- Identify protected branches and project branch conventions from repository instructions.
- Separate pre-existing changes from work requested in this session.
- Flag an active plan whose target branch differs from the current branch.
- Never discard, stage, or reformat existing changes while orienting.

## Briefing format

Return:

```markdown
# Session briefing

Repository: <name and stack>
Branch: <branch; protected or feature>
Working tree: <clean, or grouped changed files>
Active work: <spec/plan and next incomplete item>
Project commands: <lint, test, type-check, build>
Risks or blockers: <only evidence-backed items>
Recommended next action: <one action>
```

Keep the briefing concise. Cite local file paths for active work and conventions.

## Verification

- [ ] Repository instructions and package/build definition were read.
- [ ] Branch and worktree state came from Git in this session.
- [ ] Existing changes are identified and preserved.
- [ ] The next action follows the actual plan or spec, not an inferred backlog.
