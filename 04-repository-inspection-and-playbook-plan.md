---
title: Module 4 - Repository Inspection and Playbook Plan
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 4
estimated_active_time: 30-40 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 4 - Repository Inspection and Playbook Plan

## Purpose

Use Codex, another AI assistant, or a manual read-only inspection to review the repository, then refine the supplied playbook, variable, template, and requirements skeleton. The manual option applies only to this inspection activity and does not replace the required AI-development cycles beginning in Module 5.

## Learning objectives

- Review repository structure before modification.
- Keep the supplied skeleton syntax-valid while replacing only the placeholders required for Modules 5–7.
- Keep the MariaDB collection decision unresolved until the learner selects and pins it in Module 8.
- Avoid target access and unnecessary abstractions.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Run read-only inspection

Ask the available AI assistant to summarize files, constraints, missing decisions, and a minimal implementation sequence. If the assistant is temporarily unavailable, run `find`, `git status`, and `git grep` and record the same read-only summary manually in `docs/design.md`. Confirm AI access before continuing to Module 5.

### 2. Refine the provided skeleton

Review and update the existing `playbooks/deploy_lamp.yml`, `vars/lamp.yml`, `templates/index.php.j2`, `templates/app-config.php.j2`, and `requirements.yml`. Do not recreate or duplicate them.

### 3. Keep placeholders safe

A placeholder blocks execution only when the current module depends on it. Module 5 package and service work may proceed while the Module 8 MariaDB collection entry remains unresolved. Any package, path, inventory, privilege, or target variable required by the current module must be resolved before that module executes.

### 4. Validate locally

Run `git diff --check`, syntax check, and lint when available.

## Validation and evidence

- Skeleton is syntax-valid.
- Only planned files changed.
- No remote, target connection, secret, or AWS logic exists.

## Checklist

- [ ] Required inputs and learner configuration values are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the learner-confirmed development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

- Initial LAMP skeleton milestone committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest module evidence, and resume at the first unchecked item.

## Continue to

`05-packages-services-and-handlers.md`
