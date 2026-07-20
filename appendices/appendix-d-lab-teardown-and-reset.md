---
title: Appendix D - Lab Teardown and Reset
document_type: optional_appendix
version: 1.0
status: draft
owner: ACFTECH
appendix: D
estimated_active_time: 35-55 minutes
operational_impact: destructive development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Appendix D - Lab Teardown and Reset

## Purpose

Create a separate, explicitly confirmed teardown playbook that removes only the Course 1 application, database, user, and artifact state, then proves the lab can be rebuilt.

## Before you begin

Select the teardown level before writing or running tasks. Level 1 removes application files only. Level 2 also removes the training database and application user and is the course default. Level 3 additionally removes packages and requires extra caution. The exact confirmation phrase is `REMOVE_COURSE1_DEVELOPMENT_LAB`.

## Learning objectives

- Choose and document a teardown level.
- Require an exact confirmation phrase.
- Use explicit paths and purpose-built modules.
- Make teardown itself idempotent.
- Rebuild and verify the normal deployment.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Select the level

Default to Level 2: remove application files, protected configuration, artifact, training database, and application user while preserving packages and service installation.

### 2. Create a separate playbook

Use `playbooks/teardown_lamp.yml`; do not add a destroy switch to the deployment playbook.

### 3. Validate destructive scope

Assert RHEL 9, documented training identifiers, expected paths, teardown level, and the exact confirmation phrase. Do not recursively remove shared directories.

### 4. Execute twice

Run without confirmation to prove a safe block, review check mode, perform the reviewed teardown, and run again to prove no repeated change.

### 5. Rebuild twice

Run the deployment playbook to recreate the lab, validate both pages, and run again cleanly.

## Validation and evidence

- No unrelated path, user, database, package, service, or AWS resource is changed.
- Teardown and rebuild second runs are clean.
- Rollback and validation records are complete.

## Completion evidence

- Optional teardown branch ready for review.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Reference details: teardown levels and confirmation

- Level 1: remove managed site files, protected configuration, and training artifact; preserve database, packages, and services.
- Level 2 (course default): Level 1 plus remove the training database and limited application user; preserve packages and service installation.
- Level 3: Level 2 plus explicitly selected package/service removal; use only on a disposable learner-controlled lab.

The exact required confirmation phrase is:

`REMOVE_COURSE1_DEVELOPMENT_LAB`

The teardown playbook must fail before destructive tasks unless `confirm_lamp_teardown` exactly matches this phrase.
