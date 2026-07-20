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

Use Codex in read-only mode to inspect the repository, then create only the initial playbook, variable, template, and requirements skeleton.

## Learning objectives

- Review repository structure before modification.
- Create a syntax-valid skeleton with obvious placeholders.
- Keep the collection decision unresolved until approved.
- Avoid target access and unnecessary abstractions.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Run read-only inspection

Ask Codex to summarize files, constraints, missing decisions, and a minimal implementation sequence.

### 2. Refine the provided skeleton

Add `playbooks/deploy_lamp.yml`, `vars/lamp.yml`, `templates/index.php.j2`, `templates/app-config.php.j2`, and `requirements.yml`.

### 3. Keep placeholders safe

Placeholders must be obvious and must cause validation to fail before target execution if unresolved.

### 4. Validate locally

Run `git diff --check`, syntax check, and lint when available.

## Validation and evidence

- Skeleton is syntax-valid.
- Only approved files changed.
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
