---
title: Module 7 - Remote Files, FIPS Checksums, and Cleanup
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 7
estimated_active_time: 25-35 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 7 - Remote Files, FIPS Checksums, and Cleanup

## Purpose

Add controlled retrieval of one approved, non-executable training artifact using SHA-256 validation and explicit cleanup.

## Learning objectives

- Use `ansible.builtin.get_url` with a trusted SHA-256 digest.
- Reject MD5 and unsafe download patterns.
- Place or extract only approved content.
- Preserve useful failure evidence and clean successful temporary work.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Approve the artifact

Record source, version, filename, SHA-256, expected content, and destination. Stop when only MD5 or an untrusted mutable source is available.

### 2. Implement the workflow

Validate variables, create a course-specific temporary directory, download with certificate validation, place with `copy` or extract with `unarchive`, and remove temporary content after success.

### 3. Review failure behavior

Do not execute downloaded content or use `curl | bash`. Preserve failed content when policy requires troubleshooting evidence.

### 4. Test convergence

Run an invalid SHA-256 test without using MD5, restore the approved digest, then run twice.

## Validation and evidence

- SHA-256 used and MD5 absent from active implementation.
- Downloaded content is not executable.
- Cleanup and failure behavior recorded.

## Completion evidence

- FIPS-compatible artifact milestone committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Continue to

`08-mariadb-data-and-application-integration.md`
