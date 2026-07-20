# ACFTECH Course 1: AI-Assisted Ansible Automation on RHEL 9

Build, validate, refactor, publish, and extend a FIPS-enabled LAMP automation baseline through self-paced study.

## Start here

This package is the **course-content repository**. Learners create a separate **lab repository** from scratch in Module 2.

Read in this order:

1. `00-course-prerequisites-and-supplied-materials.md`
2. `00-course-overview.md`
3. `01-safe-ai-use.md`
4. **Windows learners:** complete `appendices/appendix-c-windows-engineer-workflow.md` before Module 2.
5. Modules `02` through `13`
6. Other optional appendices

The `starter-files/` directory contains every initial learner-repository file named by Module 2. Copy those files into the new lab repository; do not use the course-content repository as the lab.

## Contents

- Core modules: `00` through `13`
- Optional appendices: `appendices/appendix-a` through `appendix-d`
- Canonical learner configuration template: `course-config/course-inputs.example.yml`
- Package verification script: `tools/verify-course-package.sh`
- Copy-ready learner baseline: `starter-files/`

## Supported environment

- RHEL 9 is the supported Ansible control environment.
- The development target is RHEL 9.
- Both systems are FIPS-enabled.
- WSL2 is not supported.
- Windows Git is supported when Appendix C is completed before Module 2 and the tested commit is synchronized to RHEL 9.

## Repository sequence

1. Module 2 creates the learner repository on `main`.
2. The learner copies the provided starter files.
3. The learner creates the ignored local configuration at `course-config/course-inputs.yml`.
4. The learner commits the initial baseline on `main`.
5. The learner creates `training/lamp-foundation` from that commit.
6. Modules 3–11 build and validate the project.
7. Module 12 either records a local baseline or publishes `main` and the training branch.
8. Module 13 uses an assessment branch from reviewed `main` and supports both local-only and remote completion.

## Safety rules

The following are mandatory course rules for every learner:

- Never provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed isolated development systems.
- Review plans, diffs, target identity, and validation evidence before proceeding.
- Keep SELinux, certificate validation, SSH host-key validation, and FIPS controls enabled.
- Use SHA-256 or another specifically justified FIPS-compatible algorithm; never use MD5.

Learners working within ACF/HHS must also follow the current internal policies available to them. Learners outside ACF/HHS should follow their own applicable rules while preserving the mandatory course safety rules above.

## AI-assisted development requirement

An AI assistant is required for the designated planning, implementation, correction, and assessment exercises. Codex is optional; learners may use ChatGPT or another code assistant that can work within the same safety and file boundaries.

The learner, not the assistant, remains responsible for every decision, diff, target action, and validation result. AI receives only sanitized requirements and repository context. It must never receive credentials, secrets, private inventory, restricted host information, or target access.

If an AI assistant is temporarily unavailable, the learner may complete prerequisite checks and prepare a manual plan, but the designated AI-development cycle remains incomplete until the learner records a sanitized prompt, reviews an AI-generated proposal, requests a correction, and validates the revised result.

## Dependency release note

The course does not use an unpinned MariaDB collection. Module 8 requires the learner to compare the installed `ansible-core` version with the exact collection release's documented `requires_ansible` metadata. The current course template uses the `ansible.mysql` namespace; learners using an older course release must follow that release consistently and must not mix namespaces.
