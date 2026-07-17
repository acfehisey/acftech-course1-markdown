---
title: Module 8 - MariaDB Data and PHP Integration
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 8
estimated_active_time: 45-60 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 8 - MariaDB Data and PHP Integration

## Purpose

Complete the database-backed application using an approved pinned MariaDB collection, a least-privilege application account, and a runtime password supplied outside AI and Git.

## Learning objectives

- Pin the approved database collection and target Python dependency.
- Create the database, table, message row, and localhost application user.
- Grant only `SELECT` to the PHP account.
- Render protected configuration and query MariaDB through PDO.
- Perform task-level second-run idempotence review.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Approve dependencies

Record the collection namespace, pinned version, supported Ansible Core range, target Python package, and approval source.

### 2. Create database state

Use purpose-built database modules and the approved Unix socket. Avoid shell SQL and repeated imports.

### 3. Manage data accurately

Query current state and insert or update only when needed so the second run reports meaningful results.

### 4. Integrate PHP

Load the protected configuration, use the limited account, prepared statements, generic errors, and escaped output.

### 5. Validate twice

Require the HTTP response to contain `Hello World from MariaDB`. Compare first and second runs task by task and correct drift.

## Validation and evidence

- No password appears in Git, prompts, or evidence.
- Privileges are limited to SELECT.
- Second run has no unexplained changes.
- Controlled row drift is corrected and followed by a clean run.

## Completion evidence

- Database integration milestone committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Continue to

`09-controlled-site-change-and-idempotence.md`
