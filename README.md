# Claude Code Engineering System

An installable Claude Code plugin for taking software work from an ambiguous request to a reviewed,
release-ready change.

The system combines **skills that explain the work**, **agents that isolate bounded tasks**, and **hooks
that enforce the rules humans and models are most likely to skip**. It is intentionally stack-neutral: the
workflow discovers a repository's own commands and conventions instead of imposing a framework.

> Advice is not compliance. If a rule must hold every time, make the cheap part deterministic and leave
> judgment to the engineer.

## What this proves

This is not a prompt collection. It is a small engineering control plane:

- A seven-stage SDLC chain: `start-session → plan → plan-review → implement → review → pr-ready`
- A `skill-creator` guide for authoring, evaluating, and maintaining new skills
- Three specialized agents for source-grounded exploration, tests, and documentation
- Local hooks for branch safety, plan enforcement, formatting, and reference integrity
- Review workflow assets that separate discovery from adversarial verification
- An installer and marketplace manifest that reduce activation to one command

The public package is a sanitized, stack-neutral edition of a larger daily-use system: 39 skills, 13 hooks,
three agents, three multi-lens review workflows, and six command surfaces. Variants of that system have
been used by engineers at Briebug and KCS. No client code, client data, or private project instructions are
included here.

## Architecture

```text
request
   │
   ▼
skills ────────── explain the staged workflow and required evidence
   │
   ├── agents ─── perform bounded exploration, testing, and documentation work
   │
   ├── workflows  run independent review lenses, then verify candidate findings
   │
   └── commands ─ provide a compact operator-facing status surface
   │
   ▼
hooks ─────────── enforce non-negotiable local rules at tool boundaries
   │
   ▼
evidence ──────── plan, tests, review findings, and release-ready change
```

| Layer | Responsibility | Failure mode it prevents |
|---|---|---|
| Skills | Tell Claude what good work looks like at each stage | Improvised, context-free execution |
| Agents | Isolate narrow work with explicit inputs and outputs | One oversized context doing everything poorly |
| Workflows | Review the same artifact through independent lenses | A single reviewer sharing the author's blind spots |
| Hooks | Inspect or block tool calls deterministically | Rules being remembered only when convenient |
| Commands | Give operators fast, read-only status | Starting work without knowing branch or plan state |

The layers are deliberately asymmetric. Skills can reason about tradeoffs. Hooks should only enforce rules
that are cheap to determine, low-noise, and easy to explain when blocked. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the design decisions.

## Install

### From the marketplace

After this repository is public:

```text
/plugin marketplace add tylerkleeberger/claude-code-engineering-system
/plugin install engineering-system@tyler-kleeberger-engineering
```

Restart Claude Code, then run:

```text
/engineering-system:start-session
```

### One-command project install

The installer records the marketplace and enables the plugin at project scope so the configuration can be
shared by a team:

```bash
curl -fsSL https://raw.githubusercontent.com/tylerkleeberger/claude-code-engineering-system/main/install.sh | bash
```

For a review-first install, clone the repository and run `./install.sh --dry-run` before `./install.sh`.
The script refuses to run outside a Git repository, checks for required executables, and never edits global
Claude settings.

### Local development

```bash
git clone https://github.com/tylerkleeberger/claude-code-engineering-system.git
cd claude-code-engineering-system
npm run check
claude plugin validate .
claude --plugin-dir ./plugins/engineering-system
```

No runtime packages are required. Tests use the Node.js standard library and exercise hooks through the
same JSON event shape Claude Code sends over standard input.

## Use the workflow

| Stage | Invoke | Output |
|---|---|---|
| Orient | `/engineering-system:start-session` | Evidence-backed session briefing |
| Plan | `/engineering-system:plan` | `docs/plan.md` with acceptance criteria and exact files |
| Challenge | `/engineering-system:plan-review` | Grounded plan findings and a readiness verdict |
| Build | `/engineering-system:implement` | Small verified increments with plan state updated |
| Review | `/engineering-system:review` | Severity-ranked findings from the actual diff |
| Ship | `/engineering-system:pr-ready` | Quality evidence and a pull-request-ready summary |
| Extend | `/engineering-system:skill-creator` | A validated new or revised skill |

The chain is a default, not ceremony for ceremony's sake. The skills explicitly scale evidence to risk. A
documentation typo does not need the same planning depth as an authorization change; both still require the
agent to state what it verified.

## Deterministic enforcement

The plugin ships four local safeguards:

1. `pre-git-guard.sh` blocks destructive Git flags and direct pushes to configured protected branches.
2. `require-plan.sh` blocks source writes when the project opts into plan enforcement and no approved plan
   exists.
3. `format-written-file.sh` runs an existing project formatter against only the file just written.
4. `check-path-integrity.sh` warns when explicit local Markdown links point at files that do not exist.

Hooks consume the event JSON on standard input and return documented Claude Code hook responses. They do
not call a model, install dependencies, or use the network. Plan enforcement is opt-in through
`.claude/engineering-system.json`; branch safety is on by default. See [`docs/HOOKS.md`](docs/HOOKS.md).

## Author a new skill

A skill is useful when it captures reusable judgment—not merely a command alias. Start with a failure mode:
what repeatedly goes wrong without this guidance, and what observable evidence proves the work is done?

Create `plugins/engineering-system/skills/<name>/SKILL.md`:

```markdown
---
name: dependency-upgrade
description: Safely upgrade a project dependency when the user asks to update, replace, or audit a package.
---

# Dependency upgrade

## Inputs
- Target package and intended version range
- The repository's package manager and lockfile

## Workflow
1. Read the package manifest, lockfile, and project instructions.
2. Read current upstream migration notes.
3. Change the smallest dependency surface.
4. Run affected tests, type-check, and build.

## Verification
- [ ] Installed and resolved versions are reported from the lockfile.
- [ ] Relevant migration notes are linked.
- [ ] Every executed quality check and its result is reported.
```

Then add three kinds of test prompt:

- **Direct:** an obvious request that must trigger the skill.
- **Implicit:** a realistic request that needs the workflow without naming it.
- **Near miss:** similar vocabulary that should invoke a different skill or no skill.

Run those prompts with and without the skill, compare correctness and wasted work, revise, then run
`claude plugin validate ./plugins/engineering-system`. The bundled `skill-creator` walks through intent,
placement, progressive disclosure, evaluation, and maintenance. The full guide is in
[`docs/AUTHORING.md`](docs/AUTHORING.md).

## Design philosophy

### Read before writing

Repository instructions, package scripts, sibling implementations, and current library documentation are
inputs—not optional context. Plans and reviews cite source paths so another engineer can check the claim.

### Separate judgment from enforcement

“Review authorization boundaries” is a skill: it requires reasoning. “Never push directly to `main`” is a
hook: it is deterministic. Putting judgment into hooks creates false positives; leaving invariants in prose
creates drift.

### Fail closed only when confidence is high

Blocking hooks must have a narrow matcher, a clear reason, and an escape path through configuration. Checks
that parse prose or depend on optional tools warn and fail open.

### Evidence over ritual

The workflow does not accept “tests should pass.” It records the command, result, and relevant scope. It
does not accept a review finding without a file and line. The artifact should let a second engineer verify
the work without replaying the entire session.

## Repository map

```text
.
├── .claude-plugin/marketplace.json
├── install.sh
├── plugins/engineering-system/
│   ├── .claude-plugin/plugin.json
│   ├── skills/                 # SDLC chain + authoring guide
│   ├── agents/                 # explorer, test-writer, doc-updater
│   ├── workflows/              # review lens definitions and protocol
│   ├── commands/status.md      # compact read-only operator command
│   ├── hooks/hooks.json        # lifecycle bindings
│   └── scripts/                # deterministic local enforcement
├── docs/                       # architecture, hooks, authoring
└── tests/                      # fixture-backed hook tests
```

## Security and provenance

This public edition was curated from a private development environment. Before publication it is scanned
for credentials, personal paths, internal project names, client identifiers, environment files, and
connection strings. The private agent methodology and framework that informed the architecture are not
part of this repository.

Read [`SECURITY.md`](SECURITY.md) before enabling hooks. Contributions are licensed under the MIT License.
