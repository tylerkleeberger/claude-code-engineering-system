# Hook reference

Hooks turn a small set of engineering invariants into executable policy. They receive Claude Code event JSON
on standard input. A hook may return a blocking decision with a reason or exit silently to allow the event.

## Configuration

Create `.claude/engineering-system.json` in the target project:

```json
{
  "requirePlan": true,
  "planPath": "docs/plan.md",
  "protectedBranches": ["main", "master", "develop", "staging"],
  "sourceExtensions": ["ts", "tsx", "js", "jsx", "py", "go", "rs", "java"]
}
```

Unknown keys are ignored. Invalid JSON produces an advisory warning and falls back to safe defaults.

## `pre-git-guard.sh`

Runs before Bash tool calls. It blocks:

- `git commit` or `git push` with `--no-verify`;
- plain `--force`/`-f` pushes, while allowing `--force-with-lease` on unprotected feature branches;
- direct pushes to configured protected branches;
- destructive `git reset --hard` and `git clean -fdx` commands.

It parses the command as text only to recognize a narrow deny list. It never evaluates event input.

## `require-plan.sh`

Runs before writes and edits. It does nothing unless `requirePlan` is `true`. When enabled, it blocks writes
to configured source extensions if the plan is missing or contains `STATUS: PENDING`.

Documentation, tests, configuration, and the plan itself remain writable so an agent can recover from the
block. Set `CLAUDE_PLAN_FILE` to override the configured path for an isolated worktree.

## `format-written-file.sh`

Runs after writes and edits. It resolves the event path, rejects paths outside the current worktree, and
uses a formatter already declared by the project:

- Prettier through the local `node_modules/.bin/prettier` binary;
- Ruff format through the local environment when configured;
- `gofmt` for Go files.

Formatting is advisory and fail-open. The hook never downloads a formatter.

## `check-path-integrity.sh`

Runs after Markdown writes. It checks explicit relative Markdown links in the changed file and warns when a
target does not exist. URLs, anchors, images, and template placeholders are ignored. Because prose parsing
is inherently weaker than Git safety rules, this hook never blocks.

## Testing hooks

```bash
npm test
```

Tests create disposable Git repositories, send fixture events over stdin, and assert both allowed and
blocked paths. Add a regression test before broadening any matcher.
