# Specialist lenses

| Agent | Primary question |
|---|---|
| `correctness-reviewer` | Which inputs, states, transitions, or error paths produce the wrong behavior? |
| `security-reviewer` | Can identity, scope, input, file, network, or secret boundaries be crossed? |
| `contract-reviewer` | Do API, schema, serialization, compatibility, or data-integrity contracts break? |
| `test-reviewer` | Which acceptance or failure behaviors are unproved, flaky, or asserted at the wrong level? |
| `architecture-reviewer` | Does the change violate repository ownership, dependency direction, or established patterns? |
| `performance-reviewer` | Can work, I/O, memory, queries, or resources grow without a safe bound? |
| `experience-reviewer` | Are user states, accessibility, errors, responsiveness, and observability complete? |
| `release-risk-reviewer` | Can configuration, dependencies, migrations, rollout, rollback, or unrelated scope fail delivery? |

Select lenses from the actual change, but default to all eight for cross-boundary work. Record any omitted
lens and the evidence-based reason it does not apply.
