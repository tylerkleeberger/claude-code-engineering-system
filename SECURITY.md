# Security

## Reporting a vulnerability

Please do not open a public issue for a suspected vulnerability. Email the repository owner through the
address on the associated GitHub profile with the affected file, impact, and a minimal reproduction.

## Trust model

Claude Code hooks execute with the user's local permissions. This repository therefore keeps hook scripts
small, inspectable, offline, and dependency-free. Review `plugins/engineering-system/hooks/hooks.json` and
the referenced scripts before installation.

The plugin does not collect telemetry, make network requests, or read credentials. It only inspects the
current repository and the event JSON provided on standard input.
