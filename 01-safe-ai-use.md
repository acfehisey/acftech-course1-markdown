---
title: Module 1 - Safe AI Use for Automation
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 1
estimated_active_time: 25-35 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 1 - Safe AI Use for Automation

## Purpose

Establish a practical boundary for using AI during automation development. Learners distinguish planning, code generation, review, and execution, and learn to sanitize evidence before sharing it with an AI system.

## Learning objectives

- Classify information as safe, restricted, secret, or environment-specific.
- Create bounded prompts that forbid target access, credentials, and scope expansion.
- Review AI output as an untrusted proposal rather than production-approved code.
- Record accepted and rejected recommendations.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; learners outside ACF/HHS follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Define the authority order

Use this conditional authority order:

1. Laws, regulations, and policies that apply to the learner and the learner-controlled environment.
2. For ACF/HHS personnel, current ACF/HHS policy available through normal internal access.
3. Mandatory course safety rules in this package.
4. Reviewed project requirements and learner configuration.
5. Tool documentation and examples.

Learners who are not subject to ACF/HHS policy do not treat it as a prerequisite. State uncertainty rather than inventing a requirement.

### 2. Create a safe prompt checklist

Every implementation prompt identifies allowed files, prohibited actions, validation commands, target-access restrictions, and the expected response format.

### 3. Practice sanitization

Replace real hostnames, account identifiers, usernames, URLs, and paths with descriptive placeholders. Retain only the evidence needed to diagnose the issue.

### 4. Define learner review gates

The learner pauses to review the plan, diff, target identity, and validation evidence before changing the development target or publishing. Optional peer review may be added, but it is not required for course progress.

## Validation and evidence

- A sanitized example prompt is reviewed.
- A prohibited-data checklist is recorded.
- One unsafe AI recommendation is identified and rejected.

## Checklist

- [ ] Required inputs and learner configuration values are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the learner-confirmed development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

- Safe-use checklist complete.
- Learner can explain why AI output is not a substitute for learner review.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Resume instructions

Reopen the course package and your local readiness/safety notes. Review the prohibited-data checklist and continue at the first incomplete Module 1 item. The learner repository is created in Module 2.

## Continue to

`02-linux-vscode-git-codex-setup.md`
