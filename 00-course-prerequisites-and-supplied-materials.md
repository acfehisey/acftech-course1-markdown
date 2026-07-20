---
title: Course Prerequisites and Learner Configuration
document_type: prerequisite_readiness
version: 3.0
status: draft
owner: ACFTECH
estimated_active_time: 25-40 minutes
---

# Course Prerequisites and Learner Configuration

## Purpose

Complete this readiness check before Module 1. This is a self-paced study course. No instructor or organizational approval is required to plan, test, or execute module work in the learner's own isolated development space.

The learner is responsible for confirming that no production, shared, regulated, or restricted resources are used.

## Supported workstation patterns

Use either:

1. A RHEL 9 computer that serves as the Ansible control environment.
2. A Windows computer with Git and VS Code, plus access to a RHEL 9 remote system that serves as the Ansible control environment.

WSL2 is not supported. Windows learners must complete Appendix C before Module 2.

## Minimum lab systems

The course needs:

- One FIPS-enabled RHEL 9 Ansible control environment.
- One FIPS-enabled RHEL 9 isolated development target.
- Network and SSH connectivity from control environment to target.
- A learner account with a local development privilege-escalation method for package and service tasks.
- No production data, PII, PHI, credentials, or restricted system details.

The learner may provision these systems personally in a development account or local lab.

## Minimum tool readiness

Confirm on the RHEL 9 control environment:

```bash
cat /etc/redhat-release
fips-mode-setup --check || cat /proc/sys/crypto/fips_enabled
git --version
python3 --version
ansible --version
ansible-playbook --version
```

Required AI readiness:

- Access to ChatGPT or another AI assistant that can produce Ansible plans and bounded code proposals from sanitized context.
- A way to preserve sanitized prompts, response summaries, and human-review decisions in the learner repository.

Codex is optional. If no AI assistant is available by Module 5, stop after preparing the manual plan; the required AI-development exercises cannot be completed manually.

Recommended tools:

- Git 2.x or later
- Python 3 supported by RHEL 9
- A learner-selected Ansible Core version compatible with the chosen collections
- `ansible-lint`, when available
- VS Code on RHEL 9 or Windows
- Codex access when available

VS Code and Codex are helpful but optional. Equivalent editors and manual Git commands are acceptable.

## Learner configuration location

Module 2 copies this tracked template into the learner lab repository:

```text
course-config/course-inputs.example.yml
```

After the lab repository is created, copy it to this ignored working file:

```text
course-config/course-inputs.yml
```

The starter `.gitignore` excludes the working file. It is a learner planning record, not a secret store. Do not put passwords, tokens, private keys, or restricted identifiers in it.

Before Module 2, record readiness decisions in a temporary local note outside the course-content repository. Transfer only non-secret selections to the ignored lab file after it exists.

## Required learner decisions

Before Module 5, record:

- Control and target roles
- SSH method
- Development-only target confirmation
- Privilege-escalation method
- Package names
- Supported Ansible Core range

Before Module 7, create and record:

- The supplied harmless text artifact described in Module 7
- Its local HTTP source, filename, expected contents, and calculated SHA-256 checksum

Before Module 8, record:

- Pinned MariaDB collection and exact version
- Target Python database package status
- Database administrative access method
- Password creation and temporary runtime-injection method

Before Module 12, choose:

- Local-only completion, or
- A remote Git provider, URL, authentication method, merge approach, and tag approach

## Self-review model

The learner performs the required human reviews:

1. Review the plan before implementation.
2. Review the complete diff before target execution.
3. Confirm the target is development-only before check mode or a real run.
4. Review validation evidence before committing.
5. Review sensitive-data exposure before publication.

A second reviewer is optional unless the learner's selected environment imposes its own rules.

## Policy applicability

The course safety rules are mandatory for all learners. ACF/HHS personnel must additionally use the current internal policy sources available through their normal internal access. The course does not reproduce or replace those policies. Learners without access to ACF/HHS materials should follow the mandatory course rules and their own applicable policies.

## Readiness checklist

- [ ] I have a RHEL 9 control environment.
- [ ] I have an isolated RHEL 9 development target.
- [ ] Both systems meet the course FIPS requirement.
- [ ] SSH connectivity works.
- [ ] I know the development privilege-escalation method.
- [ ] Git, Python, and Ansible commands run on the control environment.
- [ ] I have an editor and ChatGPT access.
- [ ] Windows path, when used, is defined through Appendix C.
- [ ] I will not use production, shared, or restricted resources.
- [ ] I understand that I perform the module review gates.

## Completion evidence

Record tool versions and lab-readiness decisions in a temporary local note outside the course-content repository. No learner Git repository exists yet.

## Safe stopping point

Stop when the lab systems and minimum tools are ready.

## Resume instructions

Reopen this document, complete the first unchecked readiness item, and continue to `00-course-overview.md`.

## Continue to

`00-course-overview.md`
