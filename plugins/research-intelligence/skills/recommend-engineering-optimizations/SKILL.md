---
name: recommend-engineering-optimizations
description: Analyze a repository through parallel engineering tracks and produce substantiated optimization recommendations. Use when a team needs source-grounded technical priorities rather than a generic audit checklist.
context: fork
---

# Recommend engineering optimizations

Read `../../references/pipeline.md`, `../../references/intermediate-schema.md`, and
`../../references/ranking.md`. Read repository instructions before judging the code.

## Codebase readout

Map stack, architecture, critical flows, standards sources, active areas, test/build commands, and known
constraints. Cite `path:line`; report searches that found nothing. Local conventions outrank generic taste.

## Parallel track dispatch

Launch `codebase-analyst` in separate, read-only sessions for:

1. correctness and reliability;
2. security and trust boundaries;
3. performance and resource behavior;
4. architecture and contracts;
5. tests, observability, and failure recovery;
6. maintainability and developer experience.

All tracks receive the same repository manifest and output schema. They may cross-reference adjacent code
to verify a finding but may not widen the agreed scope. Zero findings is valid.

Correlate duplicates and reinforcement across tracks. For each candidate fix path, prefer: established
repository pattern, current official framework guidance, credible community practice, then generic principle.
Use current documentation for version-sensitive claims.

Write candidates, then **stop for the operator curation gate**. Substantiate confirmed items only. Launch
`evidence-verifier` to falsify final cards and write `.research-intelligence/engineering/intermediate.md`
with stable `OPT-NN` IDs.

## Rationalization check

| The excuse | The reality |
|---|---|
| "This is a known best practice." | A recommendation must fit this repository's version, constraints, and patterns. |
| "More findings make the audit stronger." | Unsubstantiated volume hides the few changes that matter. |
| "The agent can fix obvious items." | This workflow produces priorities; implementation needs separate scope and approval. |
| "One pass saw the whole system." | Independent tracks expose different failure modes and reduce shared blind spots. |

## Verification (before this is done)

- [ ] The readout and every recommendation cite exact repository evidence.
- [ ] Six tracks ran in isolated contexts or omissions have evidence-based reasons.
- [ ] Candidates were correlated, deduplicated, and curated by the operator.
- [ ] Version-sensitive fix paths use current primary documentation.
- [ ] A fresh verifier challenged every final card.
- [ ] The intermediate conforms to the recommendations schema.
