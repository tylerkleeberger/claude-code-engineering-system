---
name: render-research-brief
description: Render a schema-conformant research intermediate into a concise, shareable Markdown brief without changing its evidence or decisions. Use after survey, recommendation, or coordinated analysis.
---

# Render a research brief

Read `../../references/intermediate-schema.md`, the selected intermediate, and
`../../templates/research-brief.md`.

## Gate

Verify required frontmatter, headings, stable IDs, confidence values, local evidence paths, and coverage
synopsis. Stop and report missing fields rather than filling them from intuition.

## Render

1. Choose sections from the intermediate variant.
2. Build a scan-friendly priority index while preserving full recommendation cards below.
3. Preserve confidence, counterevidence, validation questions, source IDs, and URLs.
4. Use tables only for repeated comparisons; never compress nuance into an unreadable matrix.
5. Add a final "How this work was produced" appendix with dates, capabilities, inputs, intermediates,
   completed human gates, and limitations.
6. Write `.research-intelligence/briefs/<subject>-<YYYY-MM-DD>.md`.

Rendering may improve hierarchy and phrasing. It may not change scores, strengthen confidence, remove
unknowns, invent claims, or hide limitations.

## Verification (before this is done)

- [ ] The source intermediate passed conformance checks.
- [ ] Every rendered recommendation preserves its source ID and evidence.
- [ ] Confidence and limitations are at least as visible as in the intermediate.
- [ ] The output contains no full copied pages, secrets, private paths, or internal-only notes.
- [ ] The coverage appendix makes the research depth reproducible.
