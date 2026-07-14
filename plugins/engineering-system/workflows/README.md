# Review workflow

The review skills use a two-pass protocol:

1. **Discover:** assign each applicable entry in `review-lenses.json` to an independent reviewer. A reviewer
   sees the full subject but owns only one concern.
2. **Verify:** give every candidate to a fresh adversarial pass that tries to disprove it from source,
   remove duplicates, and reject style preferences.

The artifact under review stays fixed:

- Plan review judges the plan but may inspect the repository to test its claims.
- Code review judges the diff and reads adjacent code only to verify a finding.

Candidate schema:

```json
{
  "lens": "correctness",
  "severity": "must-fix",
  "subject": "path:line or quoted plan claim",
  "trigger": "specific input or state",
  "impact": "observable failure",
  "evidence": ["path:line"],
  "fix": "concrete direction"
}
```

A reviewer returning zero findings is valid. Lens completion is required; finding count is not.
