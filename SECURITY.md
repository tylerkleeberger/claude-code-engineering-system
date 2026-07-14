# Security

## Reporting a vulnerability

Please do not open a public issue for a suspected vulnerability. Email the repository owner through the
address on the associated GitHub profile with the affected file, impact, and a minimal reproduction.

## Trust model

Claude Code hooks execute with the user's local permissions. This repository therefore keeps hook scripts
small, inspectable, offline, and dependency-free. Review `plugins/engineering-system/hooks/hooks.json` and
the referenced scripts before installation.

The marketplace does not collect telemetry or own credentials. Engineering hooks are offline and inspect
only the current repository plus event JSON supplied on standard input. The research plugin may use Claude
Code's web search and fetch tools when the user explicitly invokes a research skill; source URLs and selected
claims are written only to the user's current repository.
