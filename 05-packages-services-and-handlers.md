---
title: Module 5 - Packages, Services, and Handlers
document_type: learner_module
version: 1.1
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

Perform the first controlled target changes using the approved package list, real inventory, and privilege-escalation boundary supplied in the course handoff.

## Required inputs

From `00-course-prerequisites-and-supplied-materials.md` and the controlled course-input manifest:

- Approved LAMP package names
- Approved RHEL 9 target and real inventory values
- Approved SSH and host-key method
- Approved `become` method and scope
- Target-execution reviewer

## 1. Create the real inventory

Copy the tracked example:

```bash
cp inventory/development.ini.example inventory/development.ini
```

Replace placeholders only through the secure infrastructure handoff. Confirm Git ignores it:

```bash
git check-ignore -v inventory/development.ini
git status --short
```

## 2. Enable learner-selected development privilege escalation

Module 2 intentionally used `become=False` while no target changes were authorized. For this module, enable escalation using **one** learner-recorded method from the readiness configuration:

- Inventory variables such as `ansible_become=true` and the learner-recorded method, or
- Play-level `become: true`, or
- A learner-controlled execution wrapper.

Do not store a become password in inventory, Git, or AI prompts. Do not globally enable escalation without the recorded development scope.

## 3. Verify connectivity before changes

```bash
ansible lamp_servers -i inventory/development.ini -m ansible.builtin.ping
ansible lamp_servers -i inventory/development.ini -m ansible.builtin.setup -a 'filter=ansible_distribution*'
```

Confirm the target is RHEL 9 and the isolated development host.

## 4. Use the learner-configured package list

Populate `lamp_packages` from the learner configuration file. Learners must not ask AI to select packages for the learner-controlled RHEL 9 development lab.

Use `ansible.builtin.dnf` with `state: present`, not `latest`.

Manage Apache and MariaDB with separate `ansible.builtin.systemd_service` tasks. Define restart handlers only for future configuration changes; do not notify them for package presence or PHP source changes.

## 5. Learner self-review gate: first target change

Review:

- Sanitized inventory structure
- Package and service variable diff
- Proposed tasks
- Check-mode output summary
- Rollback plan

Do not execute a real change until the named reviewer approves it.

## 6. Validate and execute

Run syntax, lint when available, check mode, real execution, and an identical second run. Investigate every unexpected change.

## Checklist

- [ ] Approved package list was supplied.
- [ ] Real inventory is ignored and untracked.
- [ ] Approved privilege escalation is enabled only for the authorized scope.
- [ ] Target identity and RHEL 9 version were confirmed.
- [ ] Learner self-review confirmed the first target change.
- [ ] First run completed.
- [ ] Second run has no unexplained changes.
- [ ] No handler ran unnecessarily.

## Completion evidence

Record the reviewed diff, check-mode result, first run, second run, package and service state, and any justified changed tasks.

## Safe stopping point

Stop after the second run is clean and validation evidence is recorded.

## Resume instructions

Confirm branch, clean working tree, ignored inventory, target identity, and the approved privilege method before continuing to Module 6.

## Continue to

`06-variables-templates-and-secret-boundaries.md`
