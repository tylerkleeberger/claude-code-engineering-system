# Evidence standard

## Capture facts, not pages

Each evidence record contains:

```markdown
# <source or subject>

- url: <canonical URL>
- title: <page or artifact title>
- publisher: <organization or author>
- captured: <ISO date>
- surface: official-site | docs | pricing | review | video | public-code | repository
- access: fetched | snippet-only | observed | unavailable

## Claims

- `<short exact or faithfully paraphrased claim>` — `<section, timestamp, or path:line>`

## Limits

- `<what this source cannot establish>`
```

Do not save full copyrighted pages. Use short excerpts only when the wording itself matters; otherwise
paraphrase and retain the URL.

## Source priority

Prefer the source nearest the claim:

1. direct runtime or repository observation;
2. official documentation, product pages, changelogs, or pricing;
3. independent user reviews or credible reporting;
4. search snippets used only as leads.

A marketing claim establishes that something is claimed, not that it works well. A single review establishes
an anecdote, not a market pattern. Label inference as inference.

## Claim ledger

Every theme or recommendation carries:

- claim;
- evidence references;
- counterevidence or missing evidence;
- confidence: `high`, `medium`, or `low`;
- last verified date.

The verifier attempts to disprove material claims before synthesis. Unsupported claims are removed, not
softened into plausibility.
