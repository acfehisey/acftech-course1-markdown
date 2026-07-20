---
title: Appendix A - Ansible Vault Secret Integration
document_type: optional_appendix
version: 1.0
status: draft
owner: ACFTECH
appendix: A
estimated_active_time: 35-50 minutes
operational_impact: local and controlled development change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Appendix A - Ansible Vault Secret Integration

## Purpose

Replace the temporary runtime password process with a small Ansible Vault file while preserving the `lamp_database_password` variable contract.

## Before you begin

Choose a learner-controlled vault-password method before creating the vault. Keep the vault password outside the repository and decide whether encrypted vault files may be committed. The learner owns password creation and rotation in this development lab.

## Learning objectives

- Keep non-secret variables readable.
- Keep the vault password outside Git and AI.
- Preserve targeted `no_log` controls.
- Test decryption failure and optional rotation.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Create an appendix branch

Begin from `main` on `appendix/ansible-vault` and establish a clean two-run baseline.

### 2. Create a secret-only vault

Create `vars/vault.yml` manually with `ansible-vault`; do not ask AI to create or inspect the real value.

### 3. Load the vault

Load the secret file after normal variables and keep all consuming tasks unchanged.

### 4. Validate and rotate

Run syntax and two real executions. When the learner chooses to practice rotation, rotate the password, expect one controlled change, validate, then run cleanly.

## Validation and evidence

- No plaintext secret or vault-password file is tracked.
- Incorrect vault password fails before target changes.
- Second run is clean.

## Completion evidence

- Optional appendix branch ready for review.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Reference details: vault decision

Before this appendix, the learner must choose and document a vault-password storage method, recovery process, and rotation process. Do not select a storage mechanism solely from an AI recommendation.
