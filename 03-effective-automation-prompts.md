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
- Write separate planning, implementation, and correction prompts for an AI assistant.
- Evaluate generated recommendations and code instead of accepting them by default.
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

Limit the AI assistant by allowed file, required Ansible module behavior, prohibited actions, validation commands, expected response format, and target-access prohibition. Require a proposed diff or complete contents only for the allowed files. Do not give the assistant permission to execute the playbook or access the target.

### 5. Define the required AI-development cycle

Use this cycle in Modules 5–9 and 13:

1. Provide the expected-state contract and sanitized repository context.
2. Request a plan without code and review its assumptions and scope.
3. Request a bounded implementation proposal.
4. Review every proposed change before applying or accepting it.
5. Record at least one accepted and one rejected recommendation.
6. Identify a defect, risk, omission, or unnecessary element and issue a corrective prompt.
7. Review the revised result, then run local validation yourself.

The correction must be meaningful. Formatting-only feedback does not demonstrate the required ability to evaluate generated automation.

## Validation and evidence

- Design and prompt plan reviewed.
- No target-changing implementation logic was generated prematurely.
- Planning, implementation, review, and correction evidence use only sanitized content.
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
