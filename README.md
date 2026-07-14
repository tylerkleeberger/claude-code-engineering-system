# Claude Code Engineering Marketplace

Three installable Claude Code systems for software delivery, parallel review, and evidence-first product
research.

This is a working marketplace, not a prompt gallery. It packages skills, specialized subagents, commands,
and deterministic hooks behind one install surface. Each plugin can stand alone; together they cover the
path from orientation and test-driven implementation through adversarial review and research-backed
prioritization.

> Advice is not compliance. Use skills and agents for judgment. Use hooks for local rules that can be
> decided quickly, deterministically, and with a clear recovery path.

## The three plugins

| Plugin | What it does | Native Claude Code components |
|---|---|---|
| `engineering-system` | Orients, plans, challenges assumptions, drives TDD, implements, reviews, and prepares a change for handoff | 8 skills, 3 agents, 1 command, 4 hook safeguards |
| `review-swarm` | Reviews one fixed plan or diff through parallel specialist contexts, then gives every candidate to a fresh falsification pass | 3 skills, 9 read-only agents |
| `research-intelligence` | Surveys a market, analyzes product opportunities and a repository in parallel, then composes an evidence-linked brief | 5 skills, 5 research and analysis agents |

The marketplace uses current Claude Code plugin conventions: one root marketplace manifest and one plugin
manifest per independently installable package. Coordination protocols live in skills and references;
`workflows/` is not presented as a native Claude Code plugin component.

## System map

```text
ambiguous request
      │
      ▼
engineering-system
  orient → plan → challenge → TDD ↔ implement → review → ship evidence
      │                         │
      │                         └── deterministic hook gates
      │
      ├──────────────► review-swarm
      │                 8 isolated specialist contexts
      │                           │
      │                    adversarial verifier
      │                           │
      │                     human verdict gate
      │
      └──────────────► research-intelligence
                        market survey
                         /        \
                product analysis  codebase analysis
                         \        /
                      coordinated synthesis
                               │
                     inspectable research brief
```

## Install

### Add the marketplace in Claude Code

```text
/plugin marketplace add tylerkleeberger/claude-code-engineering-system
```

Install the full suite:

```text
/plugin install engineering-system@tyler-kleeberger-engineering
/plugin install review-swarm@tyler-kleeberger-engineering
/plugin install research-intelligence@tyler-kleeberger-engineering
```

Or use the project-scoped installer from the Git repository that should share this configuration:

```bash
curl -fsSL https://raw.githubusercontent.com/tylerkleeberger/claude-code-engineering-system/main/install.sh | bash
```

Install one plugin with `--plugin engineering-system`, `--plugin review-swarm`, or
`--plugin research-intelligence`. Preview every command with `--dry-run`. The installer refuses to run
outside a Git worktree and never edits global Claude settings.

### Local development

```bash
git clone https://github.com/tylerkleeberger/claude-code-engineering-system.git
cd claude-code-engineering-system
npm ci
npm run check
npm run secret-scan
claude plugin validate .
```

No runtime package is required. Repository tests use the Node.js standard library.

## Engineering system

Invoke the lifecycle directly or let skill descriptions route the work:

| Stage | Skill | Evidence produced |
|---|---|---|
| Orient | `/engineering-system:start-session` | Branch, worktree, governing docs, commands, next action |
| Plan | `/engineering-system:plan` | Acceptance-linked plan with exact files and verification |
| Challenge | `/engineering-system:plan-review` | Source-grounded assumptions and readiness verdict |
| Test | `/engineering-system:tdd` | Observed red, minimal green, refactor, affected-suite evidence |
| Build | `/engineering-system:implement` | Small plan increments with current verification |
| Review | `/engineering-system:review` | Actionable findings from the actual change set |
| Handoff | `/engineering-system:pr-ready` | Fresh quality gates, secret scan, risk, and PR-ready summary |
| Extend | `/engineering-system:skill-creator` | A placed, evaluated, and validated skill |

The TDD skill is embedded in implementation when behavior can be specified first. It requires evidence that
a test failed for the intended reason before production code made it pass. It also names legitimate escape
paths for spikes, visual exploration, and legacy seams so discipline does not become theater.

### Deterministic safeguards

The engineering plugin ships four local, inspectable hooks:

1. `pre-git-guard.sh` blocks hook bypass, plain force pushes, protected-branch pushes, and destructive cleanup.
   It allows `--force-with-lease` on an unprotected feature branch.
2. `require-plan.sh` optionally blocks source writes until a project plan is approved.
3. `format-written-file.sh` uses only a formatter already installed and configured by the project.
4. `check-path-integrity.sh` warns when a changed Markdown file points to a missing local path.

Hooks consume Claude Code event JSON on standard input. They do not evaluate event input as shell, install
packages, or make network calls. See [`docs/HOOKS.md`](docs/HOOKS.md).

## Review swarm

The review plugin makes context isolation visible and testable:

1. The coordinator fixes one review subject: exact plan or base/diff, acceptance source, repository rules.
2. Eight specialist agents inspect that same subject independently: correctness, security, contracts,
   tests, architecture, performance, experience, and release risk.
3. A ninth agent starts in a fresh context and tries to falsify every candidate.
4. The coordinator removes duplicates and unsupported claims, then presents verified findings.
5. A human chooses `READY`, `READY WITH ACCEPTED RISK`, or `REVISE`.

The specialist agents are read-only and background-capable. Parallelism is used for independent discovery,
not competing edits. A zero-finding lens is valid; a finding needs a concrete trigger, impact, and tight
source location.

```text
/review-swarm:review-plan
/review-swarm:review-change
/review-swarm:recheck-findings
```

## Research intelligence

The research plugin is a reusable analysis system with persistent, diffable state:

```text
/research-intelligence:survey-competitive-landscape
/research-intelligence:recommend-product-enhancements
/research-intelligence:recommend-engineering-optimizations
/research-intelligence:run-intelligence-review
/research-intelligence:render-research-brief
```

Its core controls are:

- one isolated research session per confirmed market subject;
- separate product and six-track codebase analysis branches;
- dated URLs, evidence limits, counterevidence, and confidence on material claims;
- Markdown intermediates that separate analysis from presentation;
- human gates for competitor set, candidate curation, and final priority;
- a fresh evidence-verification pass before coordinated synthesis;
- `REUSE`, `REFRESH`, and `FRESH` modes so research compounds instead of restarting.

Evidence files save selected claims and source positions, never full copied pages. Marketing claims prove
that a capability is claimed, not that it works well. Missing evidence becomes `unknown`, not `absent`.

Outputs live under `.research-intelligence/` in the subject repository. The final brief includes a coverage
appendix showing dates, capabilities, sources, human gates, intermediates, and material limitations.

## Author a new skill

Start with a repeated failure mode, not a command alias. Define five things before drafting:

1. trigger: the real user intent that should select the skill;
2. boundary: the work it must not absorb;
3. placement: lifecycle stage, embedded behavior, situational capability, or hook-gated recovery;
4. output: the durable artifact or decision;
5. evidence: how another engineer can verify completion.

Create `plugins/<plugin>/skills/<kebab-name>/SKILL.md`:

```markdown
---
name: dependency-upgrade
description: Upgrade or replace a project dependency using the installed version, current migration guidance, and project-native verification.
---

# Dependency upgrade

## Workflow

1. Read repository instructions, manifest, lockfile, and existing wrappers.
2. Verify current upstream migration guidance for the installed version.
3. Change the smallest dependency surface.
4. Run the affected tests, type check, and build.

## Rationalization check

| The excuse | The reality |
|---|---|
| "I know this package." | Installed versions and repository wrappers determine the valid API. |

## Verification (before this is done)

- [ ] The resolved version is reported from the lockfile.
- [ ] Relevant migration guidance is linked.
- [ ] Every project-native check and result is recorded.
```

Exercise direct, implicit, near-miss, and shortcut-pressure prompts. Compare behavior with and without the
skill, revise the smallest general instruction that explains a failure, then run plugin validation. The
bundled `/engineering-system:skill-creator` and [`docs/AUTHORING.md`](docs/AUTHORING.md) contain the full
authoring contract.

## Design decisions

### Durable state beats chat memory

Session orientation, plans, research intermediates, and review manifests live in the repository. A fresh
session can reconstruct work without inheriting a prior context's assumptions.

### Context isolation is an architecture tool

Subagents get bounded questions and outputs. Parallel sessions improve independence only when they share an
explicit subject and do not mutate the same files.

### Discovery and verification are different jobs

The authoring context does not get the last word. Review and research candidates go to a fresh context whose
job is to reject weak claims.

### Fail closed only on high-confidence rules

Protected-branch safety is deterministic and may block. Prose-link parsing is weaker and only warns. Human
judgment remains at product scope, risk acceptance, and publication boundaries.

## Provenance and public boundary

This repository is a curated, stack-neutral public edition of a larger private daily-use environment. The
source snapshot included 36 skills, 13 hooks, 3 agents, 3 multi-lens review workflows, and 6 command
surfaces; variants have been used by engineers at Briebug and KCS.

The public edition demonstrates the mechanics without publishing private business methodology, custom agent
runtime internals, project instructions, client code, client data, or client-identifying detail. The
research plugin was re-authored around generic products and repositories rather than copied engagement
material.

Run `npm run secret-scan` before publication. Read [`SECURITY.md`](SECURITY.md) before enabling hooks.

## Repository map

```text
.
├── .claude-plugin/marketplace.json
├── install.sh
├── plugins/
│   ├── engineering-system/       # lifecycle, TDD, agents, hooks
│   ├── review-swarm/             # parallel specialists + verifier
│   └── research-intelligence/    # evidence pipeline + research agents
├── docs/                         # architecture, authoring, hook contracts
├── scripts/                      # validation and publication safety
└── tests/                        # fixture-backed hooks and package checks
```

MIT licensed. Focused issues and pull requests are welcome.
