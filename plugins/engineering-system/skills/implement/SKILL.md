---
name: implement
description: Execute an approved implementation plan in small verified increments. Use only after plan review has resolved blocking decisions and the current branch matches the plan.
---

# Implement

Follow the approved plan. Preserve existing work and match the repository's patterns.

## Gates

Before editing:

1. Read `docs/plan.md`; stop if its status is not `APPROVED`.
2. Confirm the current branch matches the plan and is not protected.
3. Re-read repository instructions and the files named in the next phase.
4. Check the working tree and identify pre-existing changes.

## Phase loop

For each unchecked phase:

1. Read adjacent implementations, tests, and public exports before writing.
2. Make the smallest coherent change that fulfills the phase.
3. For behavior that can be specified first, invoke `tdd` and complete a red-green-refactor loop. Otherwise,
   state the exception and add or update tests alongside the behavior.
4. Run the phase's narrow verification command.
5. Inspect the diff for unintended files, generated artifacts, secrets, and debug code.
6. Mark the phase complete only after its verification succeeds.
7. Record discoveries that change a later phase in the plan before continuing.

Do not bypass checks, suppress type errors, skip tests, or replace project conventions with a preferred
stack. If a plan claim is false, pause that phase, document the evidence, and revise the plan deliberately.

## Delegation

- Use `explorer` for bounded read-only questions about unfamiliar code.
- Use `test-writer` when behavior exists and a separate test-design pass adds value.
- Use `doc-updater` after public contracts or operator behavior change.
- Use the separately installable `review-swarm` for substantial diffs that benefit from parallel isolated
  lenses and an independent falsification pass.

Agents do not commit, widen scope, or overwrite files changed by another worker.

## Completion

Run the project-native checks appropriate to the changed surface. For user-facing work, exercise the behavior
in a browser or device and inspect console/network errors. Then hand the actual diff to `review`.

## Verification

- [ ] Every completed phase has a passing command or behavioral observation.
- [ ] Tests cover the acceptance criteria and important failure paths.
- [ ] No unrelated or pre-existing changes were modified.
- [ ] The plan reflects discoveries and current phase state.
- [ ] The full changed surface is ready for independent review.
