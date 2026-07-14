# Contributing

Issues and focused pull requests are welcome.

Before opening a pull request:

1. Explain the engineering failure mode the change addresses.
2. Prefer a deterministic script only when advice can be bypassed or forgotten.
3. Add or update a fixture-backed test for every hook behavior and package contract.
4. Run `npm run check` and `npm run secret-scan`.
5. Keep skills concise; move detailed examples or schemas into plugin-local references.
6. Treat skills and agents as native plugin components; do not invent undocumented component directories.

Use conventional commit subjects. Do not include customer code, credentials, private repository paths, or
generated evaluation output.
