---
name: pr-ready
description: Prepare a reviewed change for a pull request with fresh quality evidence. Use after implementation and review findings are resolved, before creating or updating a PR.
---

# PR ready

Prove the branch is ready to hand to another engineer. Do not create or push anything unless the user asks.

## Readiness sequence

1. Confirm the branch is not protected and the working tree contains only intended changes.
2. Read the approved plan and acceptance criteria; map each to implemented code and tests.
3. Confirm review findings are fixed, accepted with rationale, or explicitly deferred.
4. Discover quality commands from repository instructions and package/build configuration.
5. Run lint, tests, type-check, build, and required behavioral checks in the repository's documented order.
6. Inspect the final diff, dependency changes, migrations, generated files, and secret scan results.
7. Draft a concise PR title and body from verified behavior, not commit-message paraphrases.

## PR body

```markdown
## Outcome
<what changes for a user or operator>

## Approach
<important implementation and tradeoff decisions>

## Verification
- `<command>` — passed
- `<behavior>` — observed

## Risk and rollout
<migration, compatibility, rollback, or “low risk” with reason>
```

Never hide a failing or unrun check. A skipped check needs the exact reason and the next owner.

## Commit and publication safety

- Stage exact intended paths; preview the staged diff.
- Use the repository's commit convention and hooks.
- Never use `--no-verify`, force-push, or add tool attribution.
- Scan for credentials, connection strings, private paths, and customer identifiers before publication.

## Verification

- [ ] Acceptance criteria map to code and tests.
- [ ] Required checks were run fresh and results recorded.
- [ ] The final diff contains no unrelated, secret, or generated noise.
- [ ] PR text describes observable behavior, verification, and risk.
