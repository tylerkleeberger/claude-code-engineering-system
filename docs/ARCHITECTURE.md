# Architecture

## Goal

Make high-quality engineering and research behavior reusable in Claude Code without pretending every
decision can be automated.

The marketplace separates three concerns:

- `engineering-system`: staged delivery and deterministic local safeguards;
- `review-swarm`: independent discovery, adversarial verification, and human verdicts;
- `research-intelligence`: evidence acquisition, product/code analysis, and inspectable synthesis.

Each plugin installs independently. The root marketplace is distribution, not runtime coupling.

## Control layers

| Layer | Owns | Does not own |
|---|---|---|
| Skills | reusable judgment, routing intent, ordered work, evidence gates | low-level policy enforcement |
| Agents | one bounded problem in an isolated context | scope expansion or unsupervised publication |
| Hooks | fast deterministic decisions at tool boundaries | subjective architecture or product judgment |
| Commands | compact operator-facing entry points | reusable multi-stage behavior |
| References/templates | progressive disclosure and stable schemas | implicit invocation |

Claude Code does not treat a `workflows/` directory as a native plugin component. Multi-step orchestration in
this marketplace is implemented through skills that dispatch named agents and consume local references.

## Engineering control flow

1. `start-session` reconstructs durable state from the repository.
2. `plan` grounds acceptance criteria in existing code.
3. `plan-review` challenges load-bearing assumptions.
4. `tdd` pins one observable behavior with red, green, and refactor evidence.
5. `implement` advances the approved plan in small increments.
6. `review` examines the actual change set.
7. `pr-ready` reruns project-native gates and prepares a handoff.

Hooks protect only rules that are local, fast, and explainable. Formatting and prose-link checks fail open;
branch safety and opted-in plan enforcement may block.

## Review control flow

The coordinator produces one immutable subject manifest. Independent, read-only specialist sessions inspect
that subject through separate lenses. A fresh verifier receives all candidates and tries to falsify them.
Only verified findings reach the report, and only a human owner chooses the readiness verdict.

This prevents four common failures: subject drift, shared-context blind spots, finding inflation, and an
agent accepting risk on behalf of an engineer.

## Research control flow

Research uses a two-phase data model:

1. analysis skills write schema-conformant Markdown intermediates with evidence and confidence;
2. a renderer produces a shareable brief without changing claims or scores.

Competitive subjects and codebase tracks run in isolated contexts. Operator gates control expensive scope
and product judgment. Persistent state supports reuse and targeted refresh.

## Trust boundaries

Plugins run with the user's Claude Code permissions.

- Hook scripts are offline, dependency-free, and treat event input as data.
- Review agents are read-only.
- Research agents may use Claude's web search/fetch tools only when the user invokes research.
- No plugin sends telemetry or owns credentials.
- No agent commits, publishes, or accepts human risk without a separate explicit request.
- Evidence capture stores selected claims and canonical URLs, not full third-party pages.

## Extension points

Engineering hook configuration lives in `.claude/engineering-system.json`:

```json
{
  "requirePlan": true,
  "planPath": "docs/plan.md",
  "protectedBranches": ["main", "master", "develop", "staging"],
  "sourceExtensions": ["ts", "tsx", "js", "jsx", "py", "go", "rs", "java"]
}
```

Research state lives under `.research-intelligence/` in the subject repository. Review reports use the
bundled template but may be placed wherever the repository keeps plan or review evidence.
