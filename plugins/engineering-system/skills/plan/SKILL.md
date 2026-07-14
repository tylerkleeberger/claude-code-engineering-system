---
name: plan
description: Research and write an implementation plan before changing code. Use for features, bug fixes, migrations, or refactors whose solution touches multiple files or carries meaningful risk.
---

# Plan

Produce `docs/plan.md`. Planning is read-only except for the plan and a research note when one is useful.

## Preconditions

1. Run `start-session` or establish equivalent repository context.
2. Read the request, linked issue/spec, and acceptance criteria in full.
3. Identify changed layers, risk level, unknowns, and explicit non-goals.

Ask a question only when the answer changes the product contract, external side effect, or architecture.
Resolve discoverable questions from the repository and current upstream documentation.

## Research

- Read every file named in the request before proposing edits.
- Search for sibling implementations and tests; prefer established patterns.
- Verify library APIs against documentation for the installed version.
- Trace contracts across boundaries: UI to API, API to persistence, service to external dependency.
- Record claims as `path:line — exact fact`. Mark anything not found rather than guessing.

For a wide task, delegate bounded read-only exploration by layer to the explorer agent. Require exact source
evidence in every response.

## Write `docs/plan.md`

Use this structure:

```markdown
# Plan — <outcome>

STATUS: PENDING
Branch: <target branch>

## Outcome
## Acceptance criteria
## Non-goals
## Existing patterns and evidence
## Risks and decisions
## Implementation phases
- [ ] Phase 1 — <small verifiable increment>
  - Files: <exact paths, create or modify>
  - Change: <behavior and contract>
  - Verify: <specific command or observation>
## Test plan
## Rollback or recovery
## Open decisions
```

Each phase should leave the repository coherent. Do not list generic actions such as “update frontend” or
“add tests.” Name the files, contract, and observable result.

## Approval boundary

End by summarizing the load-bearing decisions. Do not edit source until the plan has been reviewed and its
status changed to `STATUS: APPROVED`.

## Rationalization check

| Shortcut | Why it fails |
|---|---|
| “The change is obvious.” | Hidden callers and project conventions are cheapest to discover before editing. |
| “I know this library.” | Installed versions and repository wrappers change the valid API. |
| “Tests can be decided later.” | A plan without observable acceptance encourages implementation-shaped scope. |

## Verification

- [ ] Every acceptance criterion maps to a phase and a test.
- [ ] Every claim about existing code cites a local path.
- [ ] Exact files and project-native verification commands are named.
- [ ] Unknowns are resolved, explicitly deferred, or presented as decisions.
- [ ] No source code was changed.
