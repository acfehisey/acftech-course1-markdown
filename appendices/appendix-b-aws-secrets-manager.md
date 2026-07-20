---
title: Appendix B - AWS Secrets Manager Runtime Lookup
document_type: optional_appendix
version: 1.0
status: draft
owner: ACFTECH
appendix: B
estimated_active_time: 40-60 minutes
operational_impact: learner-controlled AWS read and development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Appendix B - AWS Secrets Manager Runtime Lookup

## Purpose

Retrieve an existing learner-controlled test secret from AWS Secrets Manager on the RHEL 9 control environment without creating AWS resources or distributing AWS credentials to the target.

## Before you begin

This appendix is optional and requires a learner-controlled development AWS account, an existing test secret, temporary credentials, and permission to read only that secret. The learner records the account class, region, principal, secret identifier, and pinned AWS collection/SDK versions before starting. No instructor or organization approval is assumed.

## Learning objectives

- Confirm account, environment, region, principal, secret scope, and authorization boundary.
- Use pinned learner-selected AWS collection and SDK dependencies.
- Preserve `lamp_database_password` as the runtime contract.
- Fail safely before secret-dependent target changes.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Create the appendix branch

Begin from `main` on `appendix/aws-secrets-manager` and confirm a clean application baseline.

### 2. Confirm authorization

The secret and IAM permission must already exist. No production account, broad secret scope, or long-lived local credential is permitted.

### 3. Implement the lookup

Retrieve on localhost with a documented lookup, `run_once`, `delegate_to: localhost`, and `no_log`. Disable or review fact caching.

### 4. Validate failure and success

Test an invalid identifier in an uncommitted change, restore it, then run the application twice with learner-controlled temporary credentials.

## Validation and evidence

- No IAM, secret, network, or compute resource changes occur.
- No AWS credential or secret appears in Git or evidence.
- Second run has no unexplained target changes.

## Completion evidence

- Optional AWS secret-source branch ready for review.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Reference details: AWS prerequisites

Before starting, the learner records the development account class, region, principal, secret identifier handling rule, temporary authentication process, and pinned collection/SDK versions. The secret and its read permission must already exist; creating IAM permissions is outside this appendix.
