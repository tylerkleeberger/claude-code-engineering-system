---
name: skill-creator
description: Create, revise, and evaluate Claude Code skills. Use when a reusable engineering workflow needs reliable triggering, progressive disclosure, measurable behavior, and a maintained place in the system.
---

# Skill creator

Build reusable operational guidance, then test whether it changes behavior in the intended situations.

## Capture intent

Establish:

1. The repeatable failure mode the skill addresses.
2. Realistic requests that should and should not trigger it.
3. Required inputs, output artifact, and explicit non-goals.
4. Observable evidence of success.
5. Placement: stage, embedded, situational, or hook-gated.

Extract answers from the current conversation and repository before asking the user to repeat context.

## Draft

Create `skills/<kebab-name>/SKILL.md` with:

- concise YAML frontmatter (`name`, intent-based `description`);
- purpose and boundary;
- required sources to read;
- ordered workflow and decision points;
- recovery behavior for missing prerequisites;
- rationalization checks where shortcuts are tempting;
- verification criteria another engineer can observe.

Keep the body operational. Move large examples, schemas, and stable reference material into adjacent
`references/`, `scripts/`, or `assets/` directories. Scripts must be deterministic, tested, and invoked by a
relative plugin path.

## Evaluate

Create a small evaluation set with direct, implicit, near-miss, and adversarial prompts. Run representative
tasks with the draft and without it. Compare correctness, unsupported claims, missed constraints, unnecessary
work, and variance across repeats.

Use human judgment for subjective output and assertions for objective requirements. Do not optimize for
length or eloquence when the skill's purpose is behavioral reliability.

## Iterate

Read the full transcripts, not only final output. Revise the smallest general instruction that explains a
failure. If several runs repeat the same mechanical work, extract it into a script. Reject special-case rules
that improve one fixture while narrowing the real workflow.

## Integrate and maintain

- Link the skill from its upstream stage or routing surface.
- Add supporting paths to package validation.
- Document security implications for any hook or executable.
- Run `claude plugin validate` and repository checks.
- Record behavior changes in the changelog.

## Rationalization check

| Shortcut | Why it fails |
|---|---|
| “The description has the right keyword.” | Triggering depends on intent and near-miss precision. |
| “The example worked once.” | One run does not expose variance or overfitting. |
| “More MUSTs make it reliable.” | Excessive rigidity hides the purpose and fails on legitimate variants. |
| “Put everything in SKILL.md.” | Large always-loaded bodies waste context and obscure the workflow. |

## Verification

- [ ] Intent, boundary, output, evidence, and placement are explicit.
- [ ] The skill has direct, implicit, near-miss, and adversarial evaluations.
- [ ] Revisions address observed failures without fixture-specific overfitting.
- [ ] Supporting resources are local, minimal, and validated.
- [ ] Plugin validation and repository tests pass.

Read the bundled `docs/AUTHORING.md` in the marketplace repository for the full checklist and examples.
