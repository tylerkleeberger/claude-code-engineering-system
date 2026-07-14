---
name: recommend-product-enhancements
description: Produce evidence-backed product opportunities anchored to a product thesis, competitive context, and operator judgment. Use when deciding what a product should improve or validate next.
context: fork
---

# Recommend product enhancements

Read `../../references/pipeline.md`, `../../references/evidence-standard.md`,
`../../references/intermediate-schema.md`, and `../../references/ranking.md`.

## Ground the product thesis

Launch `product-analyst` against the running product when available, its repository and docs, operator input,
and the survey intermediate when present. Produce:

- core proposition and job to be done;
- users versus buyers;
- current strengths and apparent positioning;
- the product's strategic bet and its vulnerabilities;
- assumptions that require operator correction.

Write the readout before generating candidates. Every downstream recommendation must cite it.

## Generate, then curate

Generate candidates from three independent layers:

1. **competitive leverage:** parity gaps, weak competitor execution, or differentiating openings;
2. **workflow discovery:** user friction, incomplete states, or an under-served job suggested by the product;
3. **operator hypotheses:** ideas and first-hand context from `.research-intelligence/input/`.

Write all candidates with their source layer and counterevidence. Then **stop for the candidate gate**. The
operator confirms, rejects, combines, or redirects candidates before substantiation.

## Substantiate

For each confirmed candidate, launch a bounded product-analyst session. Require observation, thesis tie,
specific suggestion, shape of work, complexity, confidence, quick-win score, validation question, and
evidence. Use `evidence-verifier` to challenge the completed cards.

Write `.research-intelligence/product/intermediate.md` with stable `REC-NN` IDs. If the recommendations
converge, synthesize one direction; otherwise state non-convergence honestly.

## Verification (before this is done)

- [ ] The product thesis distinguishes evidence from assumptions.
- [ ] Candidates came from all available layers and preserve their provenance.
- [ ] The operator completed the candidate curation gate.
- [ ] Every recommendation ties to the thesis and cites resolvable evidence.
- [ ] Quick-win scores equal their rubric results and do not filter strategic work.
- [ ] The intermediate conforms to the recommendations schema.
