# ACFTECH Course 1: AI-Assisted Ansible Automation on RHEL 9

Build, validate, refactor, publish, and extend a FIPS-enabled LAMP automation baseline

## Contents

- Core modules: `00` through `13`
- Optional appendices: `appendices/appendix-a` through `appendix-d`
- RHEL 9 is the supported Ansible control environment.
- WSL2 is not supported. Windows Git is supported when code is synchronized to RHEL 9 for Ansible execution.

## Suggested repository use

1. Create a course branch from the approved baseline.
2. Complete modules in order.
3. Use module checklists and milestone commits.
4. Publish `training/lamp-foundation`, complete authorized review, merge into `main`, and tag the baseline.
5. Use `main` or `course-1-lamp-baseline-v1` for future courses.

## Safety

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.
