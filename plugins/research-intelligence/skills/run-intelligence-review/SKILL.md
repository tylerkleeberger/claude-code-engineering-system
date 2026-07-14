---
name: run-intelligence-review
description: Coordinate competitive, product, and engineering analysis into one evidence-linked brief. Use when a product decision needs market context and codebase reality considered together.
context: fork
---

# Run a coordinated intelligence review

Read `../../references/pipeline.md` and `../../references/intermediate-schema.md`.

## Choose scope

Offer four explicit modes:

- `FULL`: survey, product opportunities, and engineering optimizations;
- `PRODUCT`: survey plus product opportunities;
- `ENGINEERING`: repository optimization only;
- `COMPOSE`: use existing intermediates without new discovery.

Do not infer a broader scope than requested. Detect existing intermediates and their timestamps before
re-running work.

## Orchestrate

1. Run or refresh the survey when scope requires it; stop at its competitor gate.
2. After survey completion, run product and engineering branches concurrently when both are in scope. Each
   branch retains its own operator curation gate.
3. Read source intermediates, never rendered briefs, into composition.
4. Launch `synthesis-editor` in a fresh session to find genuine cross-angle reinforcement, tension, and
   sequencing. It must cite stable `REC-NN` and `OPT-NN` IDs.
5. Launch `evidence-verifier` against the synthesis and high-priority cards.
6. Write `.research-intelligence/coordinated/intermediate.md` from the coordinated template.
7. Invoke `render-research-brief` only after conformance checks pass.

Interleave recommendations by evidence-backed priority. Do not group them merely by source workflow. If the
angles do not reinforce one another, say so.

## Verification (before this is done)

- [ ] Scope and rerun mode were explicit.
- [ ] Every required human gate was completed by the operator.
- [ ] Composition used schema-conformant intermediates with timestamps.
- [ ] Cross-angle claims cite source IDs and survived verification.
- [ ] Recommendation IDs and evidence trace back to their source workflows.
- [ ] The final priority decision remains with the operator.
