import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
import test from 'node:test';

const root = path.resolve(import.meta.dirname, '..');
const scripts = path.join(root, 'plugins', 'engineering-system', 'scripts');

function repository() {
  const cwd = fs.mkdtempSync(path.join(os.tmpdir(), 'engineering-system-'));
  spawnSync('git', ['init', '-q', '-b', 'main'], { cwd });
  fs.mkdirSync(path.join(cwd, '.claude'), { recursive: true });
  return cwd;
}

function hook(name, event, cwd) {
  return spawnSync('bash', [path.join(scripts, name)], {
    cwd,
    input: JSON.stringify(event),
    encoding: 'utf8',
  });
}

function decision(result) {
  return result.stdout ? JSON.parse(result.stdout).hookSpecificOutput : undefined;
}

test('git guard blocks a direct push from a protected branch', () => {
  const cwd = repository();
  const result = hook('pre-git-guard.sh', { tool_input: { command: 'git push origin main' } }, cwd);
  assert.equal(result.status, 0);
  assert.equal(decision(result).permissionDecision, 'deny');
  assert.match(decision(result).permissionDecisionReason, /protected branch 'main'/);
});

test('git guard allows ordinary feature-branch commands', () => {
  const cwd = repository();
  spawnSync('git', ['switch', '-q', '-c', 'feature/example'], { cwd });
  const result = hook('pre-git-guard.sh', { tool_input: { command: 'git status --short' } }, cwd);
  assert.equal(result.status, 0);
  assert.equal(result.stdout, '');
});

test('git guard blocks bypass and destructive flags', () => {
  const cwd = repository();
  for (const command of ['git commit --no-verify -m test', 'git push --force origin feature/x', 'git reset --hard HEAD~1']) {
    const result = hook('pre-git-guard.sh', { tool_input: { command } }, cwd);
    assert.equal(decision(result).permissionDecision, 'deny', command);
  }
});

test('git guard allows force-with-lease on an unprotected feature branch', () => {
  const cwd = repository();
  spawnSync('git', ['switch', '-q', '-c', 'feature/rebase'], { cwd });
  const result = hook(
    'pre-git-guard.sh',
    { tool_input: { command: 'git push --force-with-lease origin feature/rebase' } },
    cwd,
  );
  assert.equal(result.status, 0);
  assert.equal(result.stdout, '');
});

test('git guard blocks force-with-lease to a protected branch', () => {
  const cwd = repository();
  spawnSync('git', ['switch', '-q', '-c', 'feature/rebase'], { cwd });
  const result = hook(
    'pre-git-guard.sh',
    { tool_input: { command: 'git push --force-with-lease origin HEAD:main' } },
    cwd,
  );
  assert.equal(decision(result).permissionDecision, 'deny');
  assert.match(decision(result).permissionDecisionReason, /protected branch 'main'/);
});

test('plan enforcement is opt-in', () => {
  const cwd = repository();
  const result = hook('require-plan.sh', { tool_input: { file_path: 'src/index.ts' } }, cwd);
  assert.equal(result.status, 0);
  assert.equal(result.stdout, '');
});

test('plan enforcement blocks source writes without a plan', () => {
  const cwd = repository();
  fs.writeFileSync(path.join(cwd, '.claude', 'engineering-system.json'), JSON.stringify({ requirePlan: true }));
  const result = hook('require-plan.sh', { tool_input: { file_path: 'src/index.ts' } }, cwd);
  assert.equal(decision(result).permissionDecision, 'deny');
  assert.match(decision(result).permissionDecisionReason, /approved plan/);
});

test('plan enforcement allows source writes after approval', () => {
  const cwd = repository();
  fs.writeFileSync(path.join(cwd, '.claude', 'engineering-system.json'), JSON.stringify({ requirePlan: true }));
  fs.mkdirSync(path.join(cwd, 'docs'));
  fs.writeFileSync(path.join(cwd, 'docs', 'plan.md'), '# Plan\n\nSTATUS: APPROVED\n');
  const result = hook('require-plan.sh', { tool_input: { file_path: 'src/index.ts' } }, cwd);
  assert.equal(result.status, 0);
  assert.equal(result.stdout, '');
});

test('plan enforcement never blocks test files', () => {
  const cwd = repository();
  fs.writeFileSync(path.join(cwd, '.claude', 'engineering-system.json'), JSON.stringify({ requirePlan: true }));
  const result = hook('require-plan.sh', { tool_input: { file_path: 'src/index.spec.ts' } }, cwd);
  assert.equal(result.status, 0);
  assert.equal(result.stdout, '');
});

test('path integrity warns for a missing relative markdown link', () => {
  const cwd = repository();
  const markdown = path.join(cwd, 'README.md');
  fs.writeFileSync(markdown, '[missing](docs/missing.md)\n[external](https://example.com)\n');
  const result = hook('check-path-integrity.sh', { tool_input: { file_path: markdown } }, cwd);
  assert.equal(result.status, 0);
  assert.match(result.stderr, /docs\/missing\.md/);
  assert.doesNotMatch(result.stderr, /example\.com/);
});
