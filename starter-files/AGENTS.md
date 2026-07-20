# Repository Agent Instructions

## Authority

1. Laws, regulations, and policies applicable to the learner and environment
2. For ACF/HHS personnel, current ACF/HHS policy available through normal internal access
3. Mandatory course safety rules
4. Reviewed learner configuration and project requirements
5. This file
6. Examples

## Boundaries

- Never request, display, store, or generate credentials, secrets, PII, PHI, production data, private inventory, or restricted system information.
- Start in read-only inspection mode.
- Do not connect to targets, add remotes, stage, commit, push, deploy, or change AWS resources unless the learner's reviewed task explicitly authorizes that action.
- Keep changes small and reviewable.
- Preserve RHEL 9, FIPS, SELinux, certificate validation, and SSH host-key controls.
- Use SHA-256; do not use MD5.
- Do not add roles, task includes, CI/CD, dynamic inventory, or frameworks unless a later course module requires them.
- Return assumptions, files changed, commands run, validation, risks, rollback, and learner-review points.
- When asked for a plan, return no implementation code.
- Change or propose only the files allowed by the learner's bounded implementation prompt.
- Never execute a playbook or connect to a target; the learner performs target confirmation, execution, and validation.
- Treat learner corrections as review input and return a revised, reviewable proposal without expanding scope.
