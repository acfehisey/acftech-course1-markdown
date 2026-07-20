---
title: Course Overview
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 0
estimated_active_time: 25-35 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Course Overview

## Purpose

This self-paced course prepares experienced Windows and Linux system administrators to direct, constrain, review, and correct an AI assistant while building a small Ansible-managed LAMP application on RHEL 9.

## Before beginning

Complete `00-course-prerequisites-and-supplied-materials.md`. The learner selects and manages the development lab, tools, dependencies, harmless training artifact, temporary secret process, and optional remote repository.

## Course repositories

- **Course-content repository:** this package, including modules, `course-config/`, and `starter-files/`.
- **Learner lab repository:** created from scratch in Module 2 by copying `starter-files/`.

## Learning model

Most modules are 20–40 minute micro-modules. Longer modules use independently resumable phases. No phase should require more than 40 uninterrupted minutes.

Modules 5–9 and 13 require an AI-development cycle: provide sanitized requirements, request a plan, request a bounded implementation proposal, review the proposed diff, issue at least one corrective prompt, and validate the revised work. The supplied expected-state contracts define what must be achieved; they are inputs to the learner's prompts, not replacement code.

## Learner review gates

The learner is the required human reviewer for development work.

| Gate | Required action |
|---|---|
| Plan review | Read the plan and confirm scope, assumptions, and safety boundaries before editing |
| Implementation review | Review every changed file and the complete Git diff |
| Target review | Confirm the inventory and target are development-only before check mode or execution |
| Publication review | Search current files and Git history for sensitive data before push |
| Assessment review | Apply the rubric and mandatory safety gates honestly |

External review is optional unless required by the learner's chosen environment or repository.

## Progress tracking

Every module ends with:

- A Markdown checklist
- Completion evidence
- A safe stopping point
- Resume instructions
- A final `Continue to` section
- A milestone commit where applicable

## Final application

The development target runs Apache, PHP, and MariaDB. PHP reads `Hello World from MariaDB` from a managed table. A second page and navigation demonstrate controlled change, idempotence, debugging, and refactoring.

## Course completion

The learner may publish the training branch to a personally controlled or otherwise available remote, establish `main` as the stable baseline, and tag it for future courses. Remote publication may be skipped when no suitable remote is available; local Git completion remains valid.

The final assessment uses a 100-point rubric, an 80-point passing threshold, and mandatory safety gates. It is self-scored unless the learner elects peer review.

## Checklist

- [ ] Prerequisite readiness is complete.
- [ ] Course-content and learner repositories are understood.
- [ ] I understand the learner self-review gates.
- [ ] I understand that the designated AI-development cycles are required course work.
- [ ] RHEL 9 and FIPS requirements are understood.
- [ ] Progress tracking and resume model are understood.

## Completion evidence

A completed overview checklist and a clear choice of supported workstation pattern.

## Safe stopping point

Stop after the readiness and overview checklists are complete.

## Resume instructions

Reopen this overview, confirm the checklist, then continue below.

## Continue to

`01-safe-ai-use.md`
