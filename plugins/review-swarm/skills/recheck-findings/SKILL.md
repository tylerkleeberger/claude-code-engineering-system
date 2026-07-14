---
name: recheck-findings
description: Re-evaluate prior review findings after fixes or new evidence. Use when a review report exists and the owner needs an independent disposition without rerunning discovery.
context: fork
---

# Recheck review findings

Treat each prior finding as a hypothesis, not a durable fact.

1. Read the original subject manifest, report, current diff or plan, and each cited source.
2. Launch `finding-verifier` in a fresh context with no instruction to preserve the prior verdict.
3. Classify each item: `resolved`, `still valid`, `superseded`, `not reproducible`, or `accepted risk`.
4. Cite fresh evidence for the disposition and identify any subject drift since the original review.
5. Update only the report's disposition section unless the user separately asks for fixes.

Do not resurrect rejected candidates without new evidence. Do not mark accepted risk on the owner's behalf.

## Verification (before this is done)

- [ ] Every prior material finding has exactly one fresh disposition.
- [ ] Resolved findings identify the change or evidence that resolves them.
- [ ] Still-valid findings reproduce against the current subject.
- [ ] Any new defects are labeled as new discovery, not smuggled into recheck.
