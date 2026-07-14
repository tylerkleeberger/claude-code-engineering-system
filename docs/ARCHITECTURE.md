# Architecture

## Goal

Make high-quality engineering behavior the default in an agentic coding session without pretending that
every decision can be automated.

The system splits work along one boundary:

- **Probabilistic layer:** skills and agents interpret context, compare options, and explain tradeoffs.
- **Deterministic layer:** hooks inspect concrete events and enforce narrow invariants.

That boundary is the central design decision. A prompt can teach an agent to run tests; a pre-PR gate can
prove that the tests actually ran successfully. Conversely, a shell hook cannot decide whether a domain
model is coherent without becoming brittle, slow, and misleading.

## Control flow

1. `start-session` reconstructs state from the repository, not chat history.
2. `plan` grounds acceptance criteria in existing code and writes an inspectable plan.
3. `plan-review` tests load-bearing claims before code makes them expensive.
4. `implement` changes one phase at a time and verifies each increment.
5. `review` examines only the actual change set through independent concerns.
6. `pr-ready` reruns project-native gates and prepares an evidence-backed handoff.

The workflow has two review points because they protect different assets. Plan review catches false
assumptions while they are cheap. Diff review catches implementation defects that no plan could predict.

## Component contracts

### Skills

A skill owns reusable judgment. It declares when it should run, what it must read, its ordered workflow,
and observable completion evidence. It may refer to bundled resources but must not assume files outside the
plugin root.

### Agents

An agent owns a bounded subproblem with a narrow tool set. It returns source-grounded evidence to the parent
session; it does not silently expand scope or commit changes.

### Workflows

A review workflow separates discovery and verification. Independent lenses produce candidates. A final
pass attempts to falsify each candidate against the supplied artifact before anything is reported.

### Hooks

A blocking hook is allowed only when the decision is:

- local and deterministic;
- fast enough to run at the tool boundary;
- explainable in one sentence;
- unlikely to block legitimate work;
- configurable without editing plugin code.

Advisory hooks may inspect weaker signals, but they must exit successfully when input is missing or
ambiguous.

### Commands

Commands remain as a compatibility and operator surface. New reusable behavior lives in skills because
skills support bundled resources and contextual invocation.

## Trust boundaries

The plugin runs inside a developer's repository and inherits that user's permissions. It therefore:

- never performs network requests from hooks;
- never shells through event input;
- treats paths from event JSON as data and validates their repository boundary;
- formats only files that already exist and are inside the current worktree;
- keeps blocking rules opt-in when projects differ materially.

## Extension points

Project configuration lives in `.claude/engineering-system.json`:

```json
{
  "requirePlan": true,
  "planPath": "docs/plan.md",
  "protectedBranches": ["main", "master", "develop", "staging"],
  "sourceExtensions": ["ts", "tsx", "js", "jsx", "py", "go", "rs", "java"]
}
```

Missing configuration keeps branch safety enabled and plan enforcement disabled. Projects opt into stricter
behavior explicitly, which makes shared adoption possible across stacks and branch models.
