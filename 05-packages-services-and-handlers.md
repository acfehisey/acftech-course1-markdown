---
title: Module 5 - Packages, Services, and Handlers
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 5
estimated_active_time: 35-50 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 5 - Packages, Services, and Handlers

## Purpose

Make the first controlled target changes by installing approved LAMP packages and ensuring Apache and MariaDB are enabled and running.

## Learning objectives

- Validate the target is RHEL 9.
- Use `ansible.builtin.dnf` with `state: present`, not `latest`.
- Manage services with `ansible.builtin.systemd_service`.
- Define handlers without notifying them until a real configuration change exists.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Create the real inventory

Create `inventory/development.ini` outside AI and Git. Confirm the approved development target and privilege boundary.

### 2. Add preflight checks

Gather facts and assert RHEL 9. Validate only variables used by the package and service tasks.

### 3. Implement packages and services

Use separate tasks for packages, Apache, and MariaDB. Avoid shell, command, raw, firewall, database, PHP, and AWS work.

### 4. Run twice

Perform check mode, a real run, and a second run. Investigate every unexpected change.

## Validation and evidence

- Packages and services reach intended state.
- Second run has no unexplained changes.
- No handler runs without notification.

## Completion evidence

- Package/service milestone and validation record committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Continue to

`06-variables-templates-and-secret-boundaries.md`
