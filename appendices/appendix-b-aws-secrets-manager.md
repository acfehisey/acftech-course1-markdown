---
title: Appendix B - AWS Secrets Manager Runtime Lookup
document_type: optional_appendix
version: 1.0
status: draft
owner: ACFTECH
appendix: B
estimated_active_time: 40-60 minutes
operational_impact: approved AWS read and development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Appendix B - AWS Secrets Manager Runtime Lookup

## Purpose

Retrieve an existing approved secret from AWS Secrets Manager on the RHEL 9 control environment without creating AWS resources or distributing AWS credentials to the target.

## Learning objectives

- Confirm account, environment, region, principal, secret scope, and authorization boundary.
- Use approved pinned AWS collection and SDK dependencies.
- Preserve `lamp_database_password` as the runtime contract.
- Fail safely before secret-dependent target changes.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Create the appendix branch

Begin from `main` on `appendix/aws-secrets-manager` and confirm a clean application baseline.

### 2. Confirm authorization

The secret and IAM permission must already exist. No production account, broad secret scope, or long-lived local credential is permitted.

### 3. Implement the lookup

Retrieve on localhost with an approved lookup, `run_once`, `delegate_to: localhost`, and `no_log`. Disable or review fact caching.

### 4. Validate failure and success

Test an invalid identifier in an uncommitted change, restore it, then run the application twice with approved temporary credentials.

## Validation and evidence

- No IAM, secret, network, or compute resource changes occur.
- No AWS credential or secret appears in Git or evidence.
- Second run has no unexplained target changes.

## Completion evidence

- Optional AWS secret-source branch ready for review.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Required provisioning handoff

This appendix cannot begin until the supplying owner provides the approved account class, region, principal, secret identifier handling rule, temporary authentication process, collection/SDK versions, authorization reference, and support path. The learner does not create IAM permissions or the secret as part of this appendix.
