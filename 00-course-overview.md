---
title: Course Overview
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 0
estimated_active_time: 30-40 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Course Overview

## Purpose

This course prepares experienced Windows and Linux system administrators to use ChatGPT and Codex safely while building a small Ansible-managed LAMP application on RHEL 9. Learners create the repository from scratch, develop one readable playbook, demonstrate idempotence and drift correction, refactor without premature abstraction, publish a reviewed remote baseline, and complete an independent final assessment.

## Learning objectives

- Explain the course authority order and human-review requirements.
- Use 20-40 minute micro-modules with explicit stopping and resume points.
- Understand the core project, optional branches, milestone commits, and evidence expectations.
- Recognize that WSL2 is not a supported control-environment path.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Review the course architecture

Core modules progress from safe AI use and setup through planning, implementation, idempotence, debugging, refactoring, publication, and assessment. Optional appendices cover Ansible Vault, AWS Secrets Manager, Windows Git workflows, and teardown/reset.

### 2. Set up progress tracking

Use the Markdown checklist in each module and a milestone Git commit. Resume from the latest clean commit and module-specific resume instructions.

### 3. Understand the final application

The application runs on an approved RHEL 9 development target. Apache and MariaDB are managed with Ansible. PHP reads `Hello World from MariaDB` from a managed table. A second page and navigation demonstrate controlled change.

### 4. Understand the repository baseline

The reviewed Course 1 branch is merged into `main`, tagged, and used as the starting point for future Ansible and AWS courses.

## Validation and evidence

- Course branch and progress mechanism selected.
- Required RHEL 9 control and target environments identified.
- Safety boundaries understood.

## Completion evidence

- Learner can describe the course workflow and completion criteria.
- Learner knows which tasks require human approval.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Continue to

`01-safe-ai-use.md`
