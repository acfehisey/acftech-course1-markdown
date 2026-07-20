---
title: Module 10 - Validation, Debugging, and AI-Assisted Correction
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 10
estimated_active_time: 35-50 minutes
operational_impact: controlled development change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 10 - Validation, Debugging, and AI-Assisted Correction

## Purpose

Use one learner-selected training failure to practice evidence minimization, ranked diagnosis, one-change-at-a-time correction, and repeated idempotence verification.

## Learning objectives

- Distinguish code, validation, environment, and security-control failures.
- Sanitize the smallest useful failure evidence.
- Ask AI for ranked causes before implementation.
- Apply one bounded correction and run twice.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Select one failure

Prefer an incorrect expected HTTP value for the first exercise. Other options include a broken link, missing variable, incorrect destination, or wrong file mode.

### 2. Capture evidence

Record the failing task, module, sanitized message, expected versus actual condition, and unaffected areas. Do not export full verbose output.

### 3. Diagnose before changing

Ask for ranked causes, supporting evidence, distinguishing evidence, smallest correction, and validation plan. Reject restarts, database recreation, SELinux disablement, and removed validation.

### 4. Correct and prove

Apply one correction, review the diff, run local validation, run the playbook, then run it again with identical inputs.

## Validation and evidence

- Known-good baseline recorded.
- Controlled failure and rollback documented.
- Accepted diagnosis and rejected broad recommendations recorded.
- Two post-correction runs succeed.

## Checklist

- [ ] Required inputs and learner configuration values are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the learner-confirmed development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

- Debugging workflow milestone committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest module evidence, and resume at the first unchecked item.

## Continue to

`11-refactoring-without-overengineering.md`
