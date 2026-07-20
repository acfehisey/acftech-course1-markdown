---
title: Appendix C - Windows Git and Remote RHEL 9 Workflow
document_type: optional_appendix
version: 1.0
status: draft
owner: ACFTECH
appendix: C
estimated_active_time: 25-40 minutes
operational_impact: local and remote development setup
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Appendix C - Windows Git and Remote RHEL 9 Workflow

## Purpose

Support engineers who use Git on a Windows workstation through VS Code, Git Bash, or another available Git installation while keeping Ansible execution on the RHEL 9 control environment. WSL2 remains unsupported.

## Before you begin

For Modules 2-11, choose one authoritative working tree before a remote exists: either keep the repository on RHEL 9 and edit remotely, or keep it on Windows and use an explicit secure synchronization method such as `scp`, `sftp`, or `rsync` through an available secure client. Do not edit both copies independently.

## Learning objectives

- Select Windows Git or RHEL 9 Git as the authoritative workflow.
- Synchronize reviewed commits to RHEL 9 before Ansible validation.
- Preserve LF line endings, file names, ignored inventory, and secret boundaries.
- Avoid competing uncommitted working trees.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Select the Git location

Windows Git may handle clone, branch, diff, staging, commit, fetch, pull, and push. RHEL 9 Git remains supported, especially before the remote exists.

### 2. Keep Ansible on RHEL 9

Python, collections, lint, syntax checks, target SSH, and playbook execution remain on RHEL 9.

### 3. Synchronize safely

After publication, prefer commit and push from Windows, then fetch and pull the exact branch on RHEL 9. Confirm both systems report the same commit ID.

### 4. Protect repository integrity

Use `.gitattributes`, review `core.autocrlf`, stop on whole-file rewrites, preserve filename case, and keep real inventory and secrets outside the Windows repository when required.

### 5. Simplify training

Learners with Windows Git skills need not relearn every Git operation on Linux, but must demonstrate status, diff, staging, commit, branch, remote, and sensitive-data review competence.

## Validation and evidence

- Authoritative working tree and synchronization method documented.
- RHEL 9 checkout matches the reviewed Windows commit before testing.
- No duplicate unsynchronized edits, private inventory, or secrets exist.

## Completion evidence

- Learner can safely use Windows Git and RHEL 9 Ansible.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Reference details: pre-publication synchronization

For Modules 2–11, when no remote repository exists, use one explicit method:

1. Keep the authoritative learner repository on RHEL 9 and use VS Code Remote; or
2. Use a secure file synchronization process that preserves hidden files, LF line endings, and ignored-file boundaries.

A personal or temporary public Git remote is not an acceptable synchronization shortcut. Record the chosen pre-publication method in the prerequisite record.
