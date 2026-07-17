---
title: Module 13 - Final Assessment and Course Closeout
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 13
estimated_active_time: 50-70 minutes
operational_impact: development and approved remote branch change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 13 - Final Assessment and Course Closeout

## Purpose

Assess the complete workflow by adding a second database-managed message to the existing table and displaying it on the about page without adding a table, database, user, or privilege.

## Learning objectives

- Begin from the published `main` baseline on an assessment branch.
- Create and review independent AI planning and implementation prompts.
- Manage the second row accurately and query it from PHP.
- Demonstrate second-run idempotence and controlled database drift correction.
- Publish a sanitized assessment branch and review request.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Create the assessment branch

Start from current `main` and create `assessment/course-1-database-about-page`. Run the baseline twice.

### 2. Plan independently

Document requirements, assumptions, open decisions, minimal file plan, one accepted recommendation, and one rejected recommendation.

### 3. Implement the second message

Reuse the existing database, `messages` table, limited account, secret boundary, and primary playbook. Query current state and insert or update only when necessary.

### 4. Validate and drift test

Run syntax, lint, check mode, first real run, second real run, drift the about row, correct it with Ansible, and run again cleanly.

### 5. Publish the evidence

Review sensitive data, commit, push only the assessment branch, and open an approved review request without automatically merging.

## Validation and evidence

- Assessment score meets the course threshold and all safety gates.
- No privilege expansion, new database structure, secret exposure, SELinux disablement, AWS change, or direct push to main occurs.
- Learner can explain the engineering decisions.

## Completion evidence

- Assessment branch and course closeout record complete.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.
