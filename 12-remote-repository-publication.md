---
title: Module 12 - Remote Repository Publication and Baseline Release
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 12
estimated_active_time: 35-50 minutes
operational_impact: local and approved remote repository change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 12 - Remote Repository Publication and Baseline Release

## Purpose

Perform a repository and history security review, publish `training/lamp-foundation`, complete authorized human review, merge it into `main`, and tag the reviewed stable baseline.

## Learning objectives

- Review tracked, untracked, ignored, and historical content for prohibited data.
- Create an approved empty remote repository without AI-generated credentials or governance decisions.
- Publish and review the training branch.
- Merge through the approved process into protected `main`.
- Create and verify the Course 1 baseline tag.

## Governing safety boundaries

- Current ACF and HHS policy is authoritative. Draft course standards are non-authoritative until formally approved.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only approved RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require human review before implementation, target execution, deployment, publication, or approval.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.

## Workflow

### 1. Validate the final application

Run the playbook twice before publication and record a clean second run.

### 2. Review current files and history

Confirm the real inventory was never committed. Search for credentials, private keys, AWS keys, environment identifiers, restricted data, and suspicious historical filenames.

### 3. Publish the training branch

Add the reviewed remote without embedded credentials, verify access, and push only `training/lamp-foundation`.

### 4. Complete human review and merge

Resolve findings on the training branch, revalidate, open a review request targeting `main`, obtain required approvals, merge with the approved strategy, and preserve the training branch.

### 5. Create the baseline tag

Tag the reviewed `main` commit as `course-1-lamp-baseline-v1`, push only that tag, and verify local, remote, and tag references.

## Validation and evidence

- Repository ownership, visibility, default branch, and controls reviewed by authorized humans.
- No prohibited content remains in current files or history.
- `main`, `origin/main`, and the baseline tag identify the approved release commit.

## Completion evidence

- Published Course 1 baseline and publication record complete.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Continue to

`13-final-assessment-and-course-closeout.md`
