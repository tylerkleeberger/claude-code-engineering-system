---
description: Show the current branch, working tree, active plan, and available quality commands.
allowed-tools: Bash(git status:*), Bash(git branch:*), Bash(git log:*), Read
---

# Engineering status

Report, without changing the repository:

1. Current branch and whether it is protected (`main`, `master`, `develop`, or `staging`).
2. Changed files grouped as source, tests, documentation, or configuration.
3. The status and next unchecked item in `docs/plan.md`, if it exists.
4. The project's available lint, test, type-check, and build scripts.
5. One recommended next action.

Keep the report under 20 lines. Never infer that a check passed unless you ran it in this session.
