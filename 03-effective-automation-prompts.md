---
title: Module 3 - Effective Automation Prompts
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 3
estimated_active_time: 30-40 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 3 - Effective Automation Prompts

## Purpose

Turn the LAMP project objective into a bounded design and prompt plan before implementation logic is added to the supplied skeleton.

## Learning objectives

- Define functional, Ansible, safety, and acceptance requirements.
- Create a minimal file plan.
- Write separate planning and implementation prompts for ChatGPT, Codex, another code assistant, or a manual workflow.
- Reject roles, frameworks, and scope expansion without a requirement.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Document the objective

Complete the provided `docs/design.md` with the database-backed Hello World requirement, RHEL 9 assumptions, secret boundary, FIPS requirement, and unresolved learner decisions.

### 2. Create the file plan

Plan one playbook, one non-secret variable file, a small template set, an example inventory, collection requirements, README, validation, and rollback documentation.

### 3. Write planning prompts

Ask for assumptions, risks, minimal task sequence, acceptance tests, and human-review points. Do not ask for files yet.

### 4. Write the implementation boundary

Limit the code assistant by file, module type, prohibited actions, validation commands, and target-access prohibition. When no code assistant is available, convert the same boundary into a manual implementation checklist and make each change yourself.

## Validation and evidence

- Design and prompt plan reviewed.
- No target-changing implementation logic was generated prematurely.
- A manual fallback is documented when no code assistant is available.
- Minimal structure justified.

## Checklist

- [ ] Required inputs and learner configuration values are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the learner-confirmed development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

- `docs/design.md` and `docs/prompt-plan.md` committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest module evidence, and resume at the first unchecked item.

## Continue to

`04-repository-inspection-and-playbook-plan.md`
