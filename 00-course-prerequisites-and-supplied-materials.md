---
title: Course Prerequisites and Externally Supplied Materials
document_type: prerequisite_handoff
version: 1.0
status: draft
owner: ACFTECH
estimated_active_time: 20-30 minutes
---

# Course Prerequisites and Externally Supplied Materials

## Purpose

Complete this handoff before Module 1. The learner must not invent infrastructure values, package approvals, collection versions, artifacts, credentials, reviewer assignments, or repository governance.

## Supplied-materials checklist

| Item | Supplying role | Learner acquisition path | Readiness evidence |
|---|---|---|---|
| FIPS-enabled RHEL 9 control host | Training administrator | Approved training portal or service request | `cat /etc/redhat-release`; `fips-mode-setup --check` or approved equivalent |
| FIPS-enabled RHEL 9 target host | Training administrator | Approved training portal or service request | Target identifier, environment classification, FIPS verification |
| SSH method and host-key process | Training administrator | Connection handoff | Successful approved SSH/Ansible ping |
| Privilege-escalation boundary | System owner | Access handoff | Approved `become` method and allowed command scope |
| Real inventory values | Training administrator | Secure handoff; never AI or Git | Local ignored `inventory/development.ini` |
| Approved LAMP package list | Course owner | Course release manifest | Package names and approval reference |
| Ansible Core range | Course owner | Course release manifest | Supported version range |
| MariaDB collection and version | Course owner | Course release manifest | Namespace, exact version, source |
| Target Python DB package | Course owner | Course release manifest | RHEL package name |
| Module 7 artifact manifest | Course owner | `instructor/course-inputs.example.yml` replaced through approved handoff | URL/source, version, filename, SHA-256, destination, expected contents |
| Runtime database password process | Security/system owner | Approved secret-delivery process | Source type and learner instructions; no value in Git or AI |
| MariaDB administrative access method | System owner | Target handoff | Approved Unix socket or other approved method |
| Human reviewer assignments | Course coordinator | LMS, ticket, or review workflow | Reviewer role and submission location |
| Remote repository governance | Repository owner | Module 12 handoff | Provider, owner/group, visibility, auth, reviewers, merge strategy, tag permission |
| Assessment rubric and threshold | Course owner | This package, Module 13 | 100-point rubric, 80-point threshold, mandatory safety gates |
| Support/escalation contact | Course coordinator | Course landing page | Role or queue, not personal data unless approved |

## Course release manifest

The course owner must create a controlled copy of:

`instructor/course-inputs.example.yml`

and provide approved values through the authorized course-delivery channel. The controlled file may remain outside the learner repository when it contains restricted identifiers.

## Required learner readiness checks

- [ ] I have an approved RHEL 9 control host.
- [ ] I have an approved RHEL 9 development target.
- [ ] Both systems are confirmed FIPS-enabled.
- [ ] I know the approved SSH and host-key process.
- [ ] I know when and how approved privilege escalation is enabled.
- [ ] I have the package/dependency release manifest.
- [ ] I have the Module 7 artifact manifest.
- [ ] I know the runtime secret-delivery process.
- [ ] I know where human reviews are submitted.
- [ ] I know the support/escalation path.

## Stop condition

Do not begin Module 2 until every item needed through Module 8 is supplied or explicitly marked as an instructor-led pause.


## Checklist

- [ ] Required inputs and approvals are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the approved development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.


## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest module evidence, and resume at the first unchecked item.
