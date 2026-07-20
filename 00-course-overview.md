---
title: Course Overview
document_type: learner_module
version: 1.1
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

This course prepares experienced Windows and Linux system administrators to use ChatGPT and Codex safely while building a small Ansible-managed LAMP application on RHEL 9.

## Before beginning

Complete `00-course-prerequisites-and-supplied-materials.md`. The course depends on administrator- or instructor-supplied infrastructure, versions, artifact metadata, secret-delivery instructions, reviewer assignments, and repository governance.

## Course repositories

- **Course-content repository:** this package, including modules and `starter-files/`.
- **Learner lab repository:** created from scratch in Module 2 by copying `starter-files/`.

Do not confuse the two repositories.

## Learning model

Most modules are 20–40 minute micro-modules. Longer work is divided into independently resumable phases:

- Module 8A: dependency and database design
- Module 8B: implementation and first run
- Module 8C: second run and drift validation
- Module 13A: assessment planning and implementation
- Module 13B: execution, evidence, and publication

No uninterrupted phase should exceed 40 minutes.

## Human review gates

| Gate | Required reviewer | Submission mechanism |
|---|---|---|
| Plan approval | Role named in course-input handoff | Approved LMS, ticket, or review record |
| Implementation approval | Role named in course-input handoff | Reviewed diff or prompt plan |
| Target execution approval | System owner or delegated reviewer | Approved execution checkpoint |
| Publication approval | Repository owner/reviewer | Merge request or pull request |
| Assessment approval | Course evaluator | Assessment review record |

Pause at each module’s explicit review gate.

## Progress tracking

Every module ends with:

- A Markdown checklist
- Completion evidence
- A safe stopping point
- Resume instructions
- A milestone commit where applicable

## Final application

The approved RHEL 9 development target runs Apache, PHP, and MariaDB. PHP reads `Hello World from MariaDB` from a managed table. A second page and navigation demonstrate controlled change, idempotence, debugging, and refactoring.

## Course completion

The reviewed training branch is merged into `main`, tagged as the Course 1 baseline, and used as the starting point for future Ansible and AWS courses. The final assessment uses a 100-point rubric, an 80-point passing threshold, and mandatory safety gates.

## Checklist

- [ ] Prerequisite handoff is complete.
- [ ] Course-content and learner repositories are understood.
- [ ] Human review roles and submission mechanisms are known.
- [ ] RHEL 9 and FIPS requirements are understood.
- [ ] Progress tracking and resume model are understood.

## Safe stopping point

Stop after the prerequisite checklist and reviewer handoff are complete.

## Resume instructions

Re-open this overview, confirm the prerequisite checklist, then continue to `01-safe-ai-use.md`.
