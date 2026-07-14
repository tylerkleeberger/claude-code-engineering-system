import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import test from 'node:test';

const root = path.resolve(import.meta.dirname, '..');
const pluginsRoot = path.join(root, 'plugins');

function filesUnder(directory) {
  return fs.readdirSync(directory, { withFileTypes: true }).flatMap((entry) => {
    const target = path.join(directory, entry.name);
    return entry.isDirectory() ? filesUnder(target) : [target];
  });
}

test('marketplace exposes three independently valid plugin packages', () => {
  const marketplace = JSON.parse(
    fs.readFileSync(path.join(root, '.claude-plugin', 'marketplace.json'), 'utf8'),
  );
  const expected = ['engineering-system', 'research-intelligence', 'review-swarm'];
  assert.deepEqual(
    marketplace.plugins.map(({ name }) => name).sort(),
    expected,
  );

  for (const entry of marketplace.plugins) {
    const pluginRoot = path.resolve(root, entry.source);
    const manifest = JSON.parse(
      fs.readFileSync(path.join(pluginRoot, '.claude-plugin', 'plugin.json'), 'utf8'),
    );
    assert.equal(manifest.name, entry.name);
    assert.equal(manifest.version, entry.version);
    assert.ok(fs.statSync(pluginRoot).isDirectory());
  }
});

test('plugins contain the advertised skills and isolated agents', () => {
  const counts = {
    'engineering-system': { skills: 8, agents: 3 },
    'review-swarm': { skills: 3, agents: 9 },
    'research-intelligence': { skills: 5, agents: 5 },
  };

  for (const [plugin, expected] of Object.entries(counts)) {
    const base = path.join(pluginsRoot, plugin);
    const skills = filesUnder(path.join(base, 'skills')).filter((file) => file.endsWith('SKILL.md'));
    const agents = filesUnder(path.join(base, 'agents')).filter((file) => file.endsWith('.md'));
    assert.equal(skills.length, expected.skills, `${plugin} skill count`);
    assert.equal(agents.length, expected.agents, `${plugin} agent count`);

    for (const skill of skills) {
      const contents = fs.readFileSync(skill, 'utf8');
      assert.match(contents, /^---\nname: [a-z0-9-]+\ndescription: .+\n/m, skill);
      assert.match(contents, /## Verification(?: \(before this is done\))?/, skill);
    }
  }
});

test('review swarm keeps specialist agents read-only and uses a fresh verifier', () => {
  const agents = path.join(pluginsRoot, 'review-swarm', 'agents');
  const specialists = fs
    .readdirSync(agents)
    .filter((name) => name.endsWith('-reviewer.md'));
  assert.equal(specialists.length, 8);

  for (const specialist of specialists) {
    const contents = fs.readFileSync(path.join(agents, specialist), 'utf8');
    assert.match(contents, /background: true/);
    assert.match(contents, /disallowedTools: \[Write, Edit\]/);
  }

  const verifier = fs.readFileSync(path.join(agents, 'finding-verifier.md'), 'utf8');
  assert.match(verifier, /try to falsify/i);
  assert.match(verifier, /ACCEPTED.*REJECTED/s);
});

test('research plugin preserves evidence, human gates, and intermediate output', () => {
  const contents = filesUnder(path.join(pluginsRoot, 'research-intelligence'))
    .filter((file) => file.endsWith('.md'))
    .map((file) => fs.readFileSync(file, 'utf8'))
    .join('\n');

  for (const required of [
    'operator curation gate',
    'evidence-verifier',
    'intermediate.md',
    'REUSE',
    'REFRESH',
    'FRESH',
    'unknown',
  ]) {
    assert.match(contents, new RegExp(required, 'i'), required);
  }
});

test('public package contains no private paths or prohibited project identifiers', () => {
  const publishable = [
    'README.md',
    'CHANGELOG.md',
    'CONTRIBUTING.md',
    'SECURITY.md',
    'install.sh',
    '.claude-plugin',
    'docs',
    'plugins',
  ].flatMap((entry) => {
    const target = path.join(root, entry);
    return fs.statSync(target).isDirectory() ? filesUnder(target) : [target];
  });
  const contents = publishable
    .map((file) => fs.readFileSync(file, 'utf8'))
    .join('\n');

  for (const prohibited of [
    ['/Use', 'rs/'].join(''),
    ['restore', 'united'].join(''),
    ['reach', 'well'].join(''),
    ['pay', 'zer'].join(''),
    ['go', 'carrera'].join(''),
    ['time', 'bug'].join(''),
    'briebug-signal-monitoring',
    ['command', '-center-os'].join(''),
    ['agentic', '-system'].join(''),
  ]) {
    assert.doesNotMatch(contents, new RegExp(prohibited, 'i'), prohibited);
  }
});
