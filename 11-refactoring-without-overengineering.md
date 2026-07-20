---
title: Module 11 - Refactoring Without Overengineering
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 11
estimated_active_time: 35-50 minutes
operational_impact: controlled development change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 11 - Refactoring Without Overengineering

## Purpose

Improve readability and maintainability without changing application behavior or creating an oversized role and include structure.

## Learning objectives

- Classify recommendations as defects, maintainability improvements, optional style, or premature abstraction.
- Compare minimal and role-based proposals.
- Remove obsolete placeholders and unused variables.
- Review task order, assertions, blocks, handlers, tags, and documentation.
- Prove behavior is unchanged.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Establish the baseline

Record a clean pre-refactor run and current application behavior.

### 2. Assess without modifying

Ask AI to categorize findings and provide a minimal file-by-file plan. Do not treat line count as a defect.

### 3. Select the minimal refactor

Defer roles, custom collections, multiple environments, CI/CD, and broad style rewrites to later courses.

### 4. Apply and review

Every change must solve a named problem. Preserve secret boundaries, database state, pages, SHA-256, SELinux, and validation.

### 5. Run twice and compare

Use task lists, tags, syntax, lint, check mode, two real runs, and a behavior-preservation table.

## Validation and evidence

- No new directory framework exists.
- Application and target state match the pre-refactor baseline.
- Second run has no unexplained changes.

## Checklist

- [ ] Required inputs and learner configuration values are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the learner-confirmed development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

- Minimal refactor milestone committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest module evidence, and resume at the first unchecked item.

## Continue to

`12-remote-repository-publication.md`
