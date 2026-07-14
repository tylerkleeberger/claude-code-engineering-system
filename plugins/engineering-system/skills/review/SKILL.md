---
name: review
description: Review the current change set before a pull request. Use after implementation to find correctness, security, test, performance, and maintainability defects grounded in the actual diff.
---

# Review

Review the change set as an independent engineer. Do not edit while reviewing unless the user separately asks
for fixes.

## Establish scope

Determine the intended base, then capture the committed and uncommitted diff. Read repository instructions
and the acceptance criteria. The diff is the review subject; inspect adjacent code only to verify a claim.

## Lenses

Run applicable lenses independently for a substantial diff. When the `review-swarm` plugin is installed,
invoke `/review-swarm:review-change` for isolated parallel discovery and adversarial verification:

- correctness and edge cases;
- security and authorization;
- contracts and data integrity;
- tests and failure paths;
- performance and resource use;
- architecture and repository conventions;
- user experience and accessibility;
- cross-cutting release risk.

## Finding standard

Report only actionable defects introduced or exposed by the change. Every finding needs:

- severity (`P0` through `P3`);
- tight `file:line` location;
- the concrete input or state that triggers it;
- the resulting impact;
- a practical fix direction.

Attempt to falsify each finding against callers, tests, and surrounding code. Remove stylistic preferences,
duplicates, speculative concerns, and pre-existing issues outside scope.

## Output

Lead with findings ordered by severity. If there are none, state that plainly and list residual verification
gaps, such as an unavailable browser or integration environment. Do not claim correctness beyond checks run.

## Verification

- [ ] The base and reviewed diff are explicit.
- [ ] Acceptance criteria and repository instructions were read.
- [ ] Every finding identifies a reproducible failure and tight location.
- [ ] Each finding survived an adversarial verification pass.
- [ ] Residual risks and unrun checks are disclosed.
