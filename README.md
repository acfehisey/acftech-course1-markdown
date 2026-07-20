# ACFTECH Course 1: AI-Assisted Ansible Automation on RHEL 9

Build, validate, refactor, publish, and extend a FIPS-enabled LAMP automation baseline.

## Start here

This package is the **course-content repository**. Learners create a separate **lab repository** from scratch in Module 2.

Read in this order:

1. `00-course-prerequisites-and-supplied-materials.md`
2. `00-course-overview.md`
3. Modules `01` through `13`
4. Optional appendices

The `starter-files/` directory contains every initial learner-repository file named by Module 2. Learners copy those files into their new lab repository; they do not clone this course-content repository as the lab.

## Contents

- Core modules: `00` through `13`
- Optional appendices: `appendices/appendix-a` through `appendix-d`
- Instructor handoff template: `instructor/course-inputs.example.yml`
- Copy-ready learner baseline: `starter-files/`

## Supported environment

- RHEL 9 is the supported Ansible control environment.
- The development target is RHEL 9.
- Both systems are FIPS-enabled.
- WSL2 is not supported.
- Windows Git is supported when the tested commit is synchronized to the RHEL 9 control environment.

## Repository sequence

1. Module 2 creates the learner repository on `main`.
2. The learner copies the provided starter files.
3. The learner commits the initial baseline on `main`.
4. The learner creates `training/lamp-foundation` from that commit.
5. Modules 3–11 build and validate the project.
6. Module 12 publishes the training branch, reviews it, and merges it into the already-existing `main` baseline.
7. Module 13 uses an assessment branch from reviewed `main`.

## Safety

- Current ACF and HHS policy is authoritative.
- Draft course standards remain non-authoritative until approved.
- Never provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Require the module’s named human review gate before implementation, target execution, publication, or approval.
- Keep SELinux, certificate validation, SSH host-key validation, and FIPS controls enabled.
- Use SHA-256 or another specifically approved FIPS-compatible algorithm; never use MD5.
