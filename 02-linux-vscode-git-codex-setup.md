---
title: Module 2 - RHEL 9, VS Code, Git, and Codex Setup
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 2
estimated_active_time: 35-45 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 2 - RHEL 9, VS Code, Git, and Codex Setup

## Purpose

Create an empty local repository on the approved RHEL 9 control environment and establish the minimum structure for the course. No starter repository is cloned and no remote is added.

## Learning objectives

- Initialize a Git repository with `main` and create `training/lamp-foundation`.
- Create a minimal Ansible repository structure and safe ignore rules.
- Configure VS Code and Codex with a read-only initial boundary.
- Create the first milestone commit.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Create the repository

Run `git init --initial-branch=main`, then `git switch -c training/lamp-foundation`. Create `AGENTS.md`, `.gitignore`, `.gitattributes`, `ansible.cfg`, and the course directories.

### 2. Configure Ansible

Use the development example inventory and `become=False` in the minimal configuration. Real inventory remains untracked.

### 3. Bound Codex

Open only the repository. Instruct Codex to inspect without modifying files, connecting to targets, adding remotes, or generating credentials.

### 4. Commit the baseline

Review staged content and commit with `course: initialize empty RHEL 9 Ansible workspace`.

## Validation and evidence

- `git status` is clean.
- No remote exists.
- RHEL 9 and Ansible versions are recorded.
- The example inventory is tracked and the real inventory is ignored.

## Completion evidence

- Initial repository milestone exists.
- Workspace can be resumed with minimal reorientation.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Continue to

`03-effective-automation-prompts.md`
