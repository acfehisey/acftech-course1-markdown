# Repository Agent Instructions

## Authority
1. Current ACF and HHS policy
2. Approved course release inputs
3. Reviewed project requirements
4. This file
5. Examples

## Boundaries
- Never request, display, store, or generate credentials, secrets, PII, PHI, production data, private inventory, or restricted system information.
- Start in read-only inspection mode.
- Do not connect to targets, add remotes, stage, commit, push, deploy, or change AWS resources unless the reviewed task explicitly authorizes that action.
- Keep changes small and reviewable.
- Preserve RHEL 9, FIPS, SELinux, certificate validation, and SSH host-key controls.
- Use SHA-256; do not use MD5.
- Do not add roles, task includes, CI/CD, dynamic inventory, or frameworks unless a later approved module requires them.
- Return assumptions, files changed, commands run, validation, risks, rollback, and human-review points.
