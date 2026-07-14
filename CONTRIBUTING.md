# Contributing

Issues and focused pull requests are welcome.

Before opening a pull request:

1. Explain the engineering failure mode the change addresses.
2. Prefer a deterministic script only when advice can be bypassed or forgotten.
3. Add or update a fixture-backed test for every hook behavior.
4. Run `npm run check` and `npm run secret-scan`.
5. Keep skills concise; move detailed examples or schemas into adjacent references.

Use conventional commit subjects. Do not include customer code, credentials, private repository paths, or
generated evaluation output.
