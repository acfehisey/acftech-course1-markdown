---
title: Module 6 - Variables, Templates, and Secret Boundaries
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 6
estimated_active_time: 35-45 minutes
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
- Validate Unix permissions, HTTP behavior, and SELinux behavior without disabling enforcement.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel also follow current internal policy available through normal access; other learners follow their own applicable policy.
- Never provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only the learner-confirmed isolated RHEL 9 development target.
- Keep SELinux enabled. Do not suppress or ignore SELinux denials.
- Review the complete diff and target identity before execution.

## Expected-state contract

Required files changed:

- `vars/lamp.yml`
- `playbooks/deploy_lamp.yml`
- `templates/app-config.php.j2`
- `templates/index.php.j2`
- `docs/validation.md`

Required paths and modes:

- `/etc/acftech-lamp-lab` — `root:apache`, `0750`, SELinux type `httpd_sys_content_t`
- `/etc/acftech-lamp-lab/app-config.php` — `root:apache`, `0640`, SELinux type `httpd_sys_content_t`
- `/var/www/html/index.php` — `root:root`, `0644`

Required secret contract: the variable name is `lamp_database_password`; no value is stored in tracked files. The Module 6 configuration may use an empty or `null` placeholder because database access is not enabled until Module 8.

Expected first run: directories and templates may change.

Expected second run: no unexplained changes.

## Workflow

### 1. Refine variables

Remove password values from normal variables. Record the unresolved secret source and stable variable name without a value.

### 2. Create protected paths

Manage `/etc/acftech-lamp-lab` as `root:apache` mode `0750` and the configuration as `root:apache` mode `0640`. Set `setype: httpd_sys_content_t` on both managed objects so PHP running under Apache can read the configuration while SELinux remains enforcing. Do not apply this type to unrelated `/etc` content.

### 3. Create placeholder templates

The public page loads the protected configuration but does not query MariaDB yet. It must return a harmless placeholder response and a successful HTTP status.

### 4. Generate and correct the implementation with AI

Use the Module 3 AI-development cycle with this module's expected-state contract and sanitized current files. Do not include the real inventory, any password value, protected configuration content from a target, or SELinux data containing restricted host details.

Request a plan first, then a proposed diff limited to the required files. Require purpose-built Ansible modules, explicit owner/group/mode and SELinux type, `no_log: true` for secret-bearing rendering, and no attempt to connect to MariaDB. Review the proposal and issue a meaningful corrective prompt before accepting the revised result. Record one accepted and one rejected recommendation.

### 5. Review before execution

Run:

```bash
git diff --check
git diff
ansible-playbook --syntax-check \
  -i inventory/development.ini.example \
  playbooks/deploy_lamp.yml
```

Confirm the development target and review all path, owner, group, mode, and `no_log` settings.

### 6. Execute twice

```bash
ansible-playbook \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml

ansible-playbook \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml
```

The second run must contain no unexplained changed tasks.

## Required validation commands

Validate file metadata from the control environment:

```bash
ansible lamp_servers -i inventory/development.ini -b -m ansible.builtin.stat \
  -a 'path=/etc/acftech-lamp-lab'
ansible lamp_servers -i inventory/development.ini -b -m ansible.builtin.stat \
  -a 'path=/etc/acftech-lamp-lab/app-config.php'
ansible lamp_servers -i inventory/development.ini -b -m ansible.builtin.stat \
  -a 'path=/var/www/html/index.php'
```

On the target, verify concise metadata and SELinux state:

```bash
sudo stat -c '%U:%G %a %n' \
  /etc/acftech-lamp-lab \
  /etc/acftech-lamp-lab/app-config.php \
  /var/www/html/index.php
getenforce
sudo ls -ldZ /etc/acftech-lamp-lab
sudo ls -lZ /etc/acftech-lamp-lab/app-config.php /var/www/html/index.php
```

Expected:

- `getenforce` returns `Enforcing`.
- Owners and modes match the contract.
- Directory and protected configuration report SELinux type `httpd_sys_content_t`.
- The HTTP request succeeds and returns the expected placeholder text.

```bash
curl --fail --silent --show-error http://DEVELOPMENT_TARGET/
```

Check recent Apache-related SELinux denials without weakening policy:

```bash
sudo ausearch -m AVC,USER_AVC -ts recent -c httpd
```

No new denial caused by this module should remain unresolved. If Apache cannot read the protected configuration under enforcing SELinux, stop and diagnose the label and policy boundary. Do not run `setenforce 0`, disable SELinux, or add a broad allow rule. Record the exact label or policy correction used.

## Checklist

- [ ] Required variables and paths match the expected-state contract.
- [ ] No secret value exists in Git, AI prompts, or validation evidence.
- [ ] Sanitized planning, implementation, and corrective prompts were recorded.
- [ ] An AI-generated proposal and revised result were reviewed.
- [ ] One accepted and one rejected recommendation were explained.
- [ ] Complete diff and target identity were reviewed before execution.
- [ ] File owner, group, and mode were validated.
- [ ] SELinux remained enforcing.
- [ ] SELinux labels and recent Apache denials were reviewed.
- [ ] HTTP status and expected placeholder content were validated.
- [ ] The second run has no unexplained changes.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

Record the AI-development evidence in `docs/prompt-plan.md`. Record the three target paths, owner/group/mode results, SELinux enforcement result, relevant labels, AVC review result, HTTP result, and first- and second-run recaps. Commit the template and secret-boundary milestone.

## Safe stopping point

Stop only when the second run is clean, the page works under enforcing SELinux, no unresolved denial remains, and no secret-bearing temporary material exists.

## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest Module 6 validation record, and continue at the first unchecked item.

## Continue to

`07-remote-files-and-cleanup.md`
