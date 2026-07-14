---
name: plan-review
description: Challenge an implementation plan against governing docs and the actual repository before code is written. Use after plan and before implement, especially when the plan crosses system boundaries.
---

# Plan review

Review the plan's claims, not its prose quality. The subject is fixed (`docs/plan.md`); verification may read
any relevant source or governing document.

## Intake

Read the plan, issue/spec, repository instructions, architecture decisions, and files it proposes to change.
Build a small manifest of the sources that govern the work.

## Independent lenses

Run applicable concerns independently: correctness, security, contracts, tests, architecture, performance,
experience, and release risk. When the `review-swarm` plugin is installed, invoke
`/review-swarm:review-plan` so each concern receives the same fixed plan manifest in an isolated context and
all candidates receive a fresh falsification pass.

Each candidate finding must contain:

- severity: `must-fix`, `should-fix`, or `note`;
- the exact plan claim at issue;
- repository or documentation evidence that contradicts it;
- the implementation-time failure it would cause;
- a concrete plan correction.

“Consider X” is not a finding. A preference without a violated contract or plausible failure is not a
finding.

## Adversarial verification

Before reporting, attempt to disprove every candidate. Re-open the cited source, check nearby context, and
look for an existing plan step that already resolves it. Remove duplicates and unsupported claims.

## Output

Write `docs/plan-review.md` with counts, verified findings, and a verdict:

- `READY`: no unresolved must-fix findings;
- `READY WITH CAVEATS`: accepted should-fix risks are explicit;
- `REVISE`: at least one must-fix finding remains.

Update `docs/plan.md` only after the owner accepts each correction. Change its status to `STATUS: APPROVED`
when no blocking decisions remain.

## Verification

- [ ] Every finding quotes a plan claim and cites contradictory evidence.
- [ ] Every candidate was checked by a separate verification pass.
- [ ] Findings are deduplicated and ordered by severity.
- [ ] Every must-fix has a disposition before implementation.
