# Research-intelligence pipeline

The plugin converts raw sources into inspectable decisions through five stages:

```text
scope + product context
        │
        ▼
competitive survey ───────────────┐
        │                          │
        ├── product opportunities  ├── coordinated synthesis ── rendered brief
        └── engineering analysis ──┘
```

## Persistent workspace

All run state lives in `.research-intelligence/` inside the subject repository:

```text
.research-intelligence/
├── input/                 # optional operator notes, URLs, suppressions
├── survey/
│   ├── scope.md
│   ├── evidence/<subject>.md
│   ├── analyses/<subject>.md
│   └── intermediate.md
├── product/
│   ├── readout.md
│   ├── candidates.md
│   ├── analyses/<id>.md
│   └── intermediate.md
├── engineering/
│   ├── readout.md
│   ├── tracks/<track>.md
│   ├── analyses/<id>.md
│   └── intermediate.md
├── coordinated/intermediate.md
└── briefs/<subject>-<date>.md
```

The directory is a diffable research asset, not scratch space. Evidence contains selected claims and URLs,
never wholesale copies of source pages.

## Operating modes

Every run declares the capabilities actually available: web search, full-page fetch, browser observation,
repository access, and operator-provided context. Missing optional capabilities lower confidence; they do
not get silently simulated.

Abort competitive research when no current web-search capability exists. Abort engineering analysis when
the repository cannot be read. Record every unavailable surface in the coverage appendix.

## Human gates

Stop for operator judgment at three load-bearing boundaries:

1. confirm the competitive set before broad research;
2. curate product and engineering candidates before deep substantiation;
3. accept the final priority/verdict before any implementation planning.

Do not auto-resolve these gates. The system supplies evidence; the operator owns scope and priorities.

## Repeat runs

When a prior intermediate exists, offer:

- `REUSE`: render or synthesize from the current intermediate;
- `REFRESH`: re-fetch stale or weak evidence, preserving confirmed scope;
- `FRESH`: regenerate analysis while preserving `input/`.

State the selected mode in frontmatter so a later reader can reconstruct how the brief was produced.
