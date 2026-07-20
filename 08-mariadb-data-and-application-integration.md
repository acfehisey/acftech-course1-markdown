---
title: Module 8 - MariaDB Data and PHP Integration
document_type: learner_module
version: 1.1
status: draft
owner: ACFTECH
module_number: 8
estimated_active_time: 65-95 minutes total
micro_phases:
  - 8A dependency and secret readiness: 20-30 minutes
  - 8B implementation and first run: 25-35 minutes
  - 8C second run and drift validation: 20-30 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 8 - MariaDB Data and PHP Integration

## Purpose

Complete the database-backed application using supplied dependency self-reviews and an explicit runtime secret process.

## Required inputs

The learner/learner or development-lab owner must provide:

- Supported Ansible Core range
- Approved collection namespace and exact version
- Approved collection source
- Approved target Python database package
- Approved MariaDB administrative access method
- Password creation owner
- Secure password-delivery/injection instructions
- Minimum password policy reference
- Reviewer and execution checkpoint

Learners must not derive these organization decisions from AI output.

## Runtime secret contract

The playbook consumes `lamp_database_password`. The course handoff must specify exactly how the value is made available at runtime without placing it:

- In Git
- In normal variables
- On a command line
- In shell history
- In AI prompts
- In validation evidence

The handoff must also identify who creates and rotates the training credential. Appendices A and B provide alternative implementations after the core course.

## Phase 8A - Dependency and secret readiness

- Populate `requirements.yml` from the learner configuration file.
- Install the pinned learner-selected collection through the recorded source.
- Add the learner-selected RHEL Python database package to the package list.
- Confirm the Ansible interpreter and package compatibility.
- Validate the learner-recorded administrative Unix socket or other method.
- Test only that the runtime secret source can supply the variable; do not print it.
- Obtain implementation review self-review.

Safe stopping point: dependencies are installed, the secret process is verified, and no database change has begun.

## Phase 8B - Implement and execute

- Create the database with a purpose-built module.
- Create a localhost application user with only `SELECT` on the training database.
- Create the `messages` table.
- Manage the `welcome` row with accurate change reporting.
- Render protected PHP configuration outside the document root with `no_log: true`.
- Query MariaDB through PDO with generic errors and escaped output.
- Run the first execution and validate `Hello World from MariaDB`.

Safe stopping point: first run passes and all changed tasks are understood.

## Phase 8C - Idempotence and drift

- Run again with identical inputs.
- Compare task results individually.
- Correct any repeated database-user, row, or template changes.
- Drift only the training message through the learner-controlled local administrative process.
- Confirm Ansible corrects it once.
- Run again cleanly.

## Checklist

- [ ] Dependency versions and sources were supplied and pinned.
- [ ] Target Python package was supplied.
- [ ] Administrative database access method was supplied.
- [ ] Password owner and secure runtime-delivery process were supplied.
- [ ] No password entered Git, AI, commands, or evidence.
- [ ] Application user has only the documented minimum privileges.
- [ ] First run passed.
- [ ] Second run has no unexplained changes.
- [ ] Controlled row drift was corrected and followed by a clean run.

## Completion evidence

Record pinned dependencies, secret-source method without the value, database privileges, first and second runs, controlled row-drift correction, and final application validation.

## Safe stopping point

Stop after the application reads the expected MariaDB value, the second run is clean, and any drift exercise has converged.

## Resume instructions

Resume at the next incomplete phase. Reconfirm dependency versions, runtime secret availability, branch state, and the latest validation record before execution.

## Continue to

`09-controlled-site-change-and-idempotence.md`
