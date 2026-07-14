---
name: survey-competitive-landscape
description: Build a current, evidence-linked competitive landscape for a product or category. Use when product, strategy, or engineering decisions need market context rather than generic feature lists.
context: fork
---

# Survey a competitive landscape

Read `../../references/pipeline.md`, `../../references/evidence-standard.md`, and
`../../references/intermediate-schema.md` before collecting sources.

## Scope and mode

1. Define the subject product, category, decision this research must inform, geography, time horizon, and
   explicit non-goals.
2. Inventory available web, browser, repository, and operator-input capabilities.
3. Detect prior output and obtain `REUSE`, `REFRESH`, or `FRESH` from the operator.
4. Resolve candidate subjects from direct competitors, substitutes, and category anchors.
5. **Stop for the competitor-set gate.** The operator confirms in-scope, excluded, and uncertain subjects.

## Parallel evidence collection

Launch one `competitor-researcher` session per confirmed subject, concurrently when capacity allows. Give
each the same scope and only its assigned subject. Capture official positioning, capabilities, pricing,
docs, changelogs, independent reviews, public demos, and public code when relevant.

Store only selected claims in `.research-intelligence/survey/evidence/<slug>.md` using the evidence standard.
Search snippets are leads, not final evidence.

## Independent analysis and synthesis

1. Give each subject's evidence to a fresh competitor-researcher context for a profile with strengths,
   weaknesses, pricing visibility, review signals, and unknowns.
2. Synthesize patterns across profiles, not from one memorable source.
3. Build a controlled-vocabulary capability matrix. Default to `unknown` when evidence is absent.
4. Launch `evidence-verifier` to challenge every material theme and quality opening.
5. Write `.research-intelligence/survey/intermediate.md` from the survey template.

Do not turn market observations into product recommendations in this skill. Downstream analysis owns that.

## Rationalization check

| The excuse | The reality |
|---|---|
| "The first search results define the market." | Search rank is not category fit; resolve and curate the set before broad research. |
| "The product page proves the feature is good." | It proves a claim. Execution quality needs observation or independent evidence. |
| "No evidence means absent." | No evidence means `unknown` unless an authoritative source establishes absence. |
| "One agent can compare everyone." | Per-subject contexts reduce cross-contamination and make evidence coverage inspectable. |

## Verification (before this is done)

- [ ] The operator confirmed the competitive set.
- [ ] Every profile has dated URLs, access status, claims, and limits.
- [ ] Themes cite more than one subject or are explicitly labeled single-source.
- [ ] Matrix values use the controlled vocabulary and default to unknown.
- [ ] A fresh verifier challenged material claims.
- [ ] The intermediate conforms to the survey schema.
