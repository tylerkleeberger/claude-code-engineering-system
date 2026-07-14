import fs from 'node:fs';
import path from 'node:path';

const roots = ['.claude-plugin', 'plugins'];
let count = 0;

function visit(entry) {
  for (const item of fs.readdirSync(entry, { withFileTypes: true })) {
    const target = path.join(entry, item.name);
    if (item.isDirectory()) visit(target);
    if (item.isFile() && item.name.endsWith('.json')) {
      JSON.parse(fs.readFileSync(target, 'utf8'));
      count += 1;
    }
  }
}

for (const root of roots) visit(root);
process.stdout.write(`Validated ${count} JSON files.\n`);
