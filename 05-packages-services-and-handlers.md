---
title: Module 5 - Packages, Services, and Handlers
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 5
estimated_active_time: 30-40 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 5 - Packages, Services, and Handlers

## Purpose

Perform the first controlled target changes using the learner-selected package list, ignored real inventory, and learner-defined privilege-escalation boundary.

## Required inputs

From the ignored `course-config/course-inputs.yml` in the learner repository:

- RHEL 9 LAMP package names: `httpd`, `php`, `php-mysqlnd`, and `mariadb-server`
- RHEL 9 development target and SSH method
- Host-key verification approach
- `become` method and scope

The database Python package is intentionally deferred until Module 8.

## Expected-state contract

Required files changed:

- `inventory/development.ini` — ignored and untracked
- `vars/lamp.yml`
- `playbooks/deploy_lamp.yml`
- `docs/validation.md`

Required variables:

```yaml
lamp_packages:
  - httpd
  - php
  - php-mysqlnd
  - mariadb-server
lamp_services:
  - httpd
  - mariadb
```

Required target state:

- Listed packages installed with `state: present`
- `httpd` enabled and started
- `mariadb` enabled and started
- No configuration handler runs during ordinary package/service convergence

Expected first run: package and service tasks may report `changed`.
Expected second run: no unexplained changes.

## 1. Create the real inventory

```bash
cp inventory/development.ini.example inventory/development.ini
```

Replace placeholders with the learner's development values. Confirm it is ignored:

```bash
git check-ignore -v inventory/development.ini
git status --short
```

## 2. Enable learner-selected privilege escalation

Module 2 used `become: false` while no target changes were performed. For this module, enable escalation with one learner-recorded method:

- Inventory variables such as `ansible_become=true`, or
- Play-level `become: true`, or
- A learner-controlled execution wrapper.

Do not store a become password in inventory, Git, the learner configuration, or AI prompts.

## 3. Verify connectivity before changes

```bash
ansible lamp_servers -i inventory/development.ini -m ansible.builtin.ping
ansible lamp_servers -i inventory/development.ini -m ansible.builtin.setup -a 'filter=ansible_distribution*'
```

Confirm the target is the isolated RHEL 9 development host.

## 4. Implement packages and services

Use the Module 3 AI-development cycle. Give the assistant this module's expected-state contract and sanitized current file contents. First request a minimal plan without code. After reviewing the plan, request a proposed diff limited to `vars/lamp.yml` and `playbooks/deploy_lamp.yml`.

The prompt must require `ansible.builtin.dnf` with `state: present`, not `latest`.

Use separate `ansible.builtin.systemd_service` tasks for `httpd` and `mariadb`. Define restart handlers only for later configuration changes; do not notify handlers for package presence or PHP source changes.

Review the proposal for unnecessary variables, broad privilege escalation, `state: latest`, service loops that obscure results, and unnecessary handler notifications. Record one accepted and one rejected recommendation. Issue a corrective prompt for at least one substantive defect, risk, omission, or unnecessary element, then review the revised proposal before applying it.

## 5. Learner self-review gate

Before check mode or a real run, review:

- Active branch and complete diff
- Ignored inventory status
- Package and service variables
- `become` scope
- Target identity
- Rollback plan

## 6. Validate and execute

```bash
git diff --check
ansible-playbook --syntax-check -i inventory/development.ini.example playbooks/deploy_lamp.yml
ansible-playbook --check --diff -i inventory/development.ini playbooks/deploy_lamp.yml
ansible-playbook -i inventory/development.ini playbooks/deploy_lamp.yml
ansible-playbook -i inventory/development.ini playbooks/deploy_lamp.yml
```

Investigate every unexpected change.

## Checklist

- [ ] Learner-selected package list matches the expected-state contract.
- [ ] Real inventory is ignored and untracked.
- [ ] Privilege escalation is limited to the development target scope.
- [ ] Target identity and RHEL 9 version were confirmed.
- [ ] Sanitized planning and bounded implementation prompts were recorded.
- [ ] An AI-generated proposal and meaningful corrective prompt were reviewed.
- [ ] One accepted and one rejected recommendation were explained.
- [ ] The complete diff was self-reviewed before target execution.
- [ ] First run completed.
- [ ] Second run has no unexplained changes.
- [ ] No handler ran unnecessarily.

## Completion evidence

Record the AI-development evidence in `docs/prompt-plan.md`. Record the reviewed diff, check-mode result, first run, second run, package and service state, and any justified changed tasks in `docs/validation.md`.

## Safe stopping point

Stop after the second run is clean and validation evidence is recorded.

## Resume instructions

Confirm branch, working tree, ignored inventory, target identity, and privilege method before continuing.

## Continue to

`06-variables-templates-and-secret-boundaries.md`
