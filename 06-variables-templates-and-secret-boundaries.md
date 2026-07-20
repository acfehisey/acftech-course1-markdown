---
title: Module 6 - Variables, Templates, and Secret Boundaries
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 6
estimated_active_time: 30-40 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 6 - Variables, Templates, and Secret Boundaries

## Purpose

Separate non-secret configuration from the runtime secret contract and create the protected PHP configuration and placeholder application structure.

## Learning objectives

- Define stable non-secret variables and the `lamp_database_password` runtime contract.
- Create a protected configuration directory outside the web root.
- Render secret-bearing files with `no_log`.
- Keep SELinux enabled and avoid unnecessary Apache restarts.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.


## Expected-state contract

Required files changed:

- `vars/lamp.yml`
- `playbooks/deploy_lamp.yml`
- `templates/app-config.php.j2`
- `templates/index.php.j2`
- `docs/validation.md`

Required paths and modes:

- `/etc/acftech-lamp-lab` — `root:apache`, `0750`
- `/etc/acftech-lamp-lab/app-config.php` — `root:apache`, `0640`
- `/var/www/html/index.php` — `root:root`, `0644`

Required secret contract: the variable name is `lamp_database_password`; no value is stored in tracked files. The Module 6 template may represent the unresolved value safely but must not attempt a database query yet.

Expected first run: directories and templates may change.  
Expected second run: no unexplained changes.

## Workflow

### 1. Refine variables

Remove password placeholders from normal variables. Record the unresolved secret source and stable variable name without a value.

### 2. Create protected paths

Manage `/etc/acftech-lamp-lab` as `root:apache` mode `0750` and the configuration as `root:apache` mode `0640`.

### 3. Create placeholder templates

The protected config contains no real password yet. The public page loads the config but does not query the database.

### 4. Validate twice

Review permissions, HTTP behavior, and second-run idempotence.

## Validation and evidence

- No secret exists in Git or AI evidence.
- Protected paths and modes are correct.
- SELinux remains enabled.

## Checklist

- [ ] Required inputs and learner configuration values are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the learner-confirmed development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

- Template and secret-boundary milestone committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest module evidence, and resume at the first unchecked item.

## Continue to

`07-remote-files-and-cleanup.md`
