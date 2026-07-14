import fs from 'node:fs';
import path from 'node:path';

const file = process.argv[2];
if (!file || !fs.existsSync(file)) process.exit(0);

const directory = path.dirname(path.resolve(file));
const content = fs.readFileSync(file, 'utf8');
const pattern = /(?<!!)\[[^\]]*\]\(([^)\s]+)(?:\s+["'][^"']*["'])?\)/g;
const missing = new Set();

for (const match of content.matchAll(pattern)) {
  const target = match[1];
  if (!target || target.startsWith('#') || target.startsWith('<') || /^[a-z][a-z0-9+.-]*:/i.test(target)) continue;
  const clean = decodeURIComponent(target.split('#')[0]);
  if (!clean || clean.includes('{') || clean.includes('}')) continue;
  if (!fs.existsSync(path.resolve(directory, clean))) missing.add(target);
}

if (missing.size > 0) {
  process.stderr.write(`engineering-system: ${file} contains unresolved local links:\n`);
  for (const target of missing) process.stderr.write(`  - ${target}\n`);
}
