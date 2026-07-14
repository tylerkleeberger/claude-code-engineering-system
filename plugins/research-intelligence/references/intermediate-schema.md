# Intermediate schema

Intermediates are Markdown with YAML frontmatter so they remain readable, editable, and useful in diffs.

## Common frontmatter

```yaml
---
skill: <producer>
variant: survey | recommendations | coordinated
generated: <ISO timestamp>
subject: <product or repository name>
mode: reuse | refresh | fresh
capabilities: [web-search, web-fetch, browser, repository, operator-input]
inputs:
  - <path or URL>
schema_version: 1.0
---
```

## Survey variant

Required sections:

1. `# Market context`
2. `# Competitive themes`
3. `# Quality openings`
4. `# Capability matrix`
5. `# Subject profiles`
6. `# Unknowns and next research`
7. `# Coverage synopsis`

Matrix cells use only: `strong`, `present`, `weak`, `claimed`, `absent`, `unknown`, `n/a`.

## Recommendations variant

Required sections:

1. `# Product readout` or `# Codebase readout`
2. `# Direction` (product variant only; may state honest non-convergence)
3. `# Recommendations`
4. `# Unknowns and validation`
5. `# Coverage synopsis`

Each recommendation includes:

```text
id, title, source-track, observation, why-it-matters, suggestion, shape-of-work,
complexity, confidence, quick-win score, validation-question, evidence
```

## Coordinated variant

Required sections:

1. `# Product readout` when available
2. `# Codebase readout` when available
3. `# Cross-angle synthesis`
4. `# Prioritized recommendations`
5. `# Competitive context` when available
6. `# Unknowns and next research`
7. `# Coverage synopsis`

Preserve source recommendation IDs. Interleave by evidence-backed priority; never renumber away traceability.

## Conformance gate

Before rendering, verify frontmatter, required headings, unique IDs, resolvable local evidence paths, valid
confidence values, and a non-empty coverage synopsis. Stop on malformed input rather than inventing missing
content.
