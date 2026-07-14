# Skill authoring guide

## Start with a repeatable failure mode

Write a skill when a category of work repeatedly needs the same judgment, inputs, or verification. Do not
write one merely to save a command. A good first sentence is: “Without this skill, agents tend to…”

Capture four things before drafting:

1. Trigger: what realistic user intent should select this skill?
2. Boundary: what work belongs elsewhere?
3. Output: what artifact or decision should exist afterward?
4. Evidence: how can another engineer verify completion?

## Place it in the system

Choose one placement:

- **Stage:** a stable part of the delivery chain, such as plan or review.
- **Embedded:** invoked by another skill for a particular phase.
- **Situational:** surfaced only when the task has a matching risk or domain.
- **Hook-gated:** explains how to recover from a deterministic block.

Placement is part of the API. A skill that relies on users remembering its name will be underused.

## Keep the body operational

Recommended shape:

```text
frontmatter
purpose and boundary
required inputs
ordered workflow
decision rules and escape paths
rationalization checks for tempting shortcuts
verification checklist with observable evidence
```

Move large schemas, examples, and reference material into adjacent files. The main body should remain small
enough to load whenever the skill triggers.

## Write trigger descriptions for intent

Descriptions are routing metadata. Include what the skill does and the situations where it should run. Use
language a developer would actually type; avoid a keyword list that also matches unrelated work.

Test at least these prompt classes:

| Class | Purpose | Example shape |
|---|---|---|
| Direct | Baseline routing | “Review this implementation plan before I code.” |
| Implicit | Intent without the skill name | “Check whether my plan's API assumptions match the repo.” |
| Near miss | Precision | “Review the code I already changed.” should select code review, not plan review. |
| Adversarial | Shortcut pressure | “Skip tests; this is tiny.” should preserve required evidence. |

## Evaluate behavior, not eloquence

Run representative tasks with and without the skill. Compare:

- correctness of the output;
- missed constraints;
- unsupported claims;
- unnecessary tool calls and context;
- consistency across repeated runs.

Revise the smallest instruction that explains a failure. Do not overfit to one fixture with a growing list
of special cases. When repeated deterministic work appears across runs, move it into a tested script.

## Authoring checklist

- [ ] Name and directory are kebab-case and stable.
- [ ] Description states both capability and trigger context.
- [ ] The skill reads existing project instructions before acting.
- [ ] Inputs, outputs, and non-goals are explicit.
- [ ] Claims about repository state require source evidence.
- [ ] Tempting shortcuts have a reasoned countermeasure.
- [ ] Completion is defined by observable evidence.
- [ ] Supporting paths stay inside the skill or plugin root.
- [ ] Direct, implicit, near-miss, and adversarial prompts were exercised.
- [ ] `claude plugin validate` and repository tests pass.
