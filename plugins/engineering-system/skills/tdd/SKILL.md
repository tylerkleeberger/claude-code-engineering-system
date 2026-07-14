---
name: tdd
description: Drive a feature or bug fix from observable behavior through red, green, and refactor. Use when behavior can be specified before production code, especially for regressions and contract-heavy changes.
---

# Test-driven development

Use tests to discover and protect behavior, not to decorate an implementation after it exists.

## Preconditions

1. Read the approved plan, acceptance criteria, changed boundary, and existing tests.
2. Identify the smallest externally observable behavior for the next increment.
3. Match the repository's test level, style, fixtures, and native command.

If no approved plan is required for this repository, write a three-line behavior contract before editing.

## Red-green-refactor loop

For each behavior:

1. **Red:** write one focused test that expresses the behavior and its important failure path.
2. Run the narrow test and prove it fails for the expected reason. A syntax error or missing fixture is not red.
3. **Green:** make the smallest production change that makes the test pass.
4. Run the narrow test, then the affected suite.
5. **Refactor:** improve names or structure without changing behavior; keep the suite green.
6. Record the behavior and evidence before starting the next increment.

Prefer public contracts over private methods. Mock at external boundaries, not inside the unit under test.
For a defect, first reproduce the original failure with a regression test.

## When strict test-first is not the right first move

- A disposable spike may establish feasibility, but its code is discarded before the production loop.
- Pure visual exploration may begin with a prototype, then lock accepted states with browser or visual tests.
- Untestable legacy seams may require a characterization test or a minimal seam extraction first.

Name the exception and return to observable behavior as soon as the uncertainty is resolved.

## Rationalization check

| The excuse | The reality |
|---|---|
| "I'll add tests once the design settles." | Tests written afterward inherit the design's blind spots; one behavior at a time lets the design settle safely. |
| "This change is too small." | Small regressions are ideal TDD candidates because the expected failure is cheap to isolate. |
| "The test passed immediately, so we're done." | A test that never demonstrated red may not exercise the new behavior at all. |
| "The suite is slow." | Run the narrow target in the loop and the affected suite at the increment boundary. |

## Verification (before this is done)

- [ ] Every new behavior has a test that was observed failing for the expected reason.
- [ ] The narrow target and affected suite pass with commands recorded.
- [ ] Tests assert behavior and failure paths without weakening existing assertions.
- [ ] Refactoring left the suite green and introduced no skipped tests.
