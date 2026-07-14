---
name: review-plan
description: Challenge an implementation plan with parallel specialist agents before code is written. Use after planning when assumptions cross architecture, security, data, UI, or release boundaries.
context: fork
---

# Review an implementation plan

Read `references/review-protocol.md` and `references/lenses.md`. The fixed subject is the plan; repository
source is evidence used to test its claims.

## Process

1. Read the complete plan, acceptance criteria, repository instructions, and every file the plan names.
2. Record the plan path, status, target branch, governing sources, and exact assumptions as the manifest.
3. Launch applicable specialists concurrently in isolated contexts. Ask each to find only plan defects that
   would cause implementation failure, rework, regression, or an unverified acceptance criterion.
4. Require each candidate to quote the plan claim and cite contradictory source evidence.
5. Send all candidates to `finding-verifier` in a fresh session.
6. Write the verified report. Do not modify or approve the plan until the owner accepts dispositions.

Verdict meanings:

- `READY`: no unresolved material finding;
- `READY WITH ACCEPTED RISK`: caveats are explicit and accepted;
- `REVISE`: at least one P0/P1 plan failure remains.

## Verification (before this is done)

- [ ] Every plan claim under review maps to a governing source or an explicit unknown.
- [ ] Applicable specialists ran independently against the same plan manifest.
- [ ] Every finding quotes the plan and cites evidence that contradicts or exposes a gap in it.
- [ ] A fresh verifier rejected unsupported, duplicate, and already-resolved candidates.
- [ ] Plan approval remains a human decision.
