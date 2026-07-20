---
title: Course Prerequisites and Learner Configuration
document_type: prerequisite_readiness
version: 2.0
status: draft
owner: ACFTECH
estimated_active_time: 25-40 minutes
---

# Course Prerequisites and Learner Configuration

## Purpose

Complete this readiness check before Module 1. This is a self-paced study course. No instructor, course coordinator, or organizational approval is required to plan, test, or execute module work in the learner's own development space.

The learner is responsible for confirming that the selected systems are safe for training and that no production, shared, regulated, or restricted resources are used.

## Supported workstation patterns

Use either:

1. A RHEL 9 computer that meets the minimum requirements and serves as the Ansible control environment.
2. A Windows computer with Git and VS Code, plus access to a RHEL 9 remote system that serves as the Ansible control environment.

WSL2 is not a supported path for this course.

## Minimum lab systems

The course needs:

- One FIPS-enabled RHEL 9 Ansible control environment.
- One FIPS-enabled RHEL 9 development target, which may be a separate virtual machine or another isolated development system.
- Network and SSH connectivity from the control environment to the target.
- A learner account with an approved local development privilege-escalation method for package and service tasks.
- No production data, PII, PHI, credentials, or restricted system details.

The learner may provision these systems personally in an authorized development account or local lab.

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

Recommended tools:

- Git 2.x or later
- Python 3 supported by RHEL 9
- Ansible Core version selected in `course-config/course-inputs.yml`
- `ansible-lint`, when available
- VS Code on RHEL 9 or Windows
- ChatGPT access
- Codex access when available

VS Code and Codex are helpful but not required to complete every exercise. Equivalent text editors and manual Git commands are acceptable.

## Learner configuration file

Copy:

```text
course-config/course-inputs.example.yml
```

to a private working copy named:

```text
course-config/course-inputs.yml
```

The private file is a learner planning record, not a secret store. Do not put passwords, tokens, private keys, or restricted identifiers in it. The course-content package provides recommended defaults; the learner records the values actually used in the lab.

## Required readiness decisions

Before Module 5, record:

- Control and target system roles
- SSH method
- Development-only target confirmation
- Privilege-escalation method
- Package names
- Supported Ansible Core range

Before Module 7, record or create:

- A harmless training artifact
- Its source, filename, purpose, expected contents, and SHA-256 checksum

Before Module 8, record:

- Pinned MariaDB collection and version
- Target Python database package
- Database administrative access method
- Password creation and temporary runtime-injection method

Before Module 12, choose:

- Remote Git provider and repository URL, or document that remote publication is skipped
- Authentication method
- Merge and tag approach for a personally controlled repository

## Self-review model

The learner performs the required human reviews:

1. Review the plan before implementation.
2. Review the complete diff before target execution.
3. Confirm the target is development-only before check mode or a real run.
4. Review validation evidence before committing.
5. Review sensitive-data exposure before publication.

A second reviewer is optional unless the learner's environment or repository imposes its own rules.

## Readiness checklist

- [ ] I have a RHEL 9 control environment.
- [ ] I have an isolated RHEL 9 development target.
- [ ] Both systems meet the course FIPS requirement.
- [ ] SSH connectivity works.
- [ ] I know the development privilege-escalation method.
- [ ] Git, Python, and Ansible commands run on the control environment.
- [ ] I have an editor and ChatGPT access.
- [ ] I copied and reviewed the learner configuration template.
- [ ] I will not use production, shared, or restricted resources.
- [ ] I understand that I am responsible for the module review gates.

## Completion evidence

Record the tool versions and lab readiness decisions in a local note. Do not record secrets or private target details in the course-content repository.

## Safe stopping point

Stop when the lab systems and minimum tools are ready. A learner repository does not exist yet, so no Git repository check is required here.

## Resume instructions

Reopen this document, complete the first unchecked readiness item, and then continue to `00-course-overview.md`.
