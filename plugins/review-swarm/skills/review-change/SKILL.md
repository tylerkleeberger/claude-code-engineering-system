---
name: review-change
description: Review a code change through parallel specialist agents and an independent falsification pass. Use after implementation and before pull-request readiness for substantial or cross-boundary diffs.
context: fork
---

# Review a change with a specialist swarm

Read `references/review-protocol.md`, `references/lenses.md`, and the repository's instructions before
dispatching.

## Establish one subject

1. Determine the intended base from repository conventions or the active pull request.
2. Capture committed and uncommitted changes without modifying them.
3. Read the issue, acceptance criteria, and governing architecture docs.
4. Write the subject manifest described in the protocol. Do not let agents choose different bases.

## Parallel discovery

Launch every applicable plugin specialist as an independent subagent session. Dispatch all independent
lenses concurrently when host capacity allows; otherwise use deterministic batches. Give each agent:

- the complete subject manifest;
- its single assigned lens;
- permission to inspect adjacent code only to verify the subject;
- the finding schema and a strict no-edit boundary.

Collect candidates without merging them yet. Zero findings is valid.

## Independent recheck

Launch `finding-verifier` in a fresh session with the manifest and all candidates. It must try to disprove
each claim, inspect cited context, identify duplicates, and return accepted/rejected dispositions.

The parent session then writes the report using `templates/review-report.md`. Lead with verified findings in
severity order. Never present an unverified candidate as a defect.

## Rationalization check

| The excuse | The reality |
|---|---|
| "One broad reviewer is faster." | One context shares blind spots across security, contracts, tests, and release risk. |
| "Eight agents should find eight issues." | Lens completion matters; a zero-finding result is evidence, not failure. |
| "The citation looks plausible." | Recheck opens the cited source and tries to falsify the trigger and impact. |
| "The swarm can fix findings as it goes." | Discovery and editing in the same pass changes the subject and destroys review traceability. |

## Verification (before this is done)

- [ ] The base, subject, acceptance source, and omitted lenses are explicit.
- [ ] Every applicable lens ran in an isolated subagent context.
- [ ] Every reported finding survived a fresh adversarial recheck.
- [ ] Findings have tight locations, triggers, impacts, evidence, and fix directions.
- [ ] The human verdict remains pending until the owner chooses it.
