---
title: Module 8 - MariaDB Data and PHP Integration
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 8
estimated_active_time: 65-95 minutes total
micro_phases:
  - 8A dependency and secret readiness: 20-30 minutes
  - 8B plan, implement, and review: 25-35 minutes
  - 8C execute, idempotence, and drift: 20-30 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 8 - MariaDB Data and PHP Integration

## Purpose

Complete the database-backed application using learner-selected pinned dependencies and a local runtime secret process that keeps the secret outside Git, AI, command arguments, and validation evidence.

## Expected-state contract

Required dependency decisions:

- Pin an exact `community.mysql` version compatible with the learner's Ansible Core version.
- Install `python3-PyMySQL` on the RHEL 9 target in this module.
- Use the local MariaDB Unix socket for administrative module access when available.

Required data model:

- Database: `acftech_lamp_lab`
- Application user: `acftech_lamp_app`
- User host: `localhost`
- Table: `messages`
- Columns:
  - `message_key` varchar primary key
  - `message_text` varchar or text, not null
- Managed row:
  - key: `welcome`
  - value: `Hello World from MariaDB`
- Application user privilege: `SELECT` only on `acftech_lamp_lab.*`

Required files changed:

- `requirements.yml`
- `course-config/course-inputs.yml` — ignored learner record
- `vars/lamp.yml`
- `playbooks/deploy_lamp.yml`
- `templates/app-config.php.j2`
- `templates/index.php.j2`
- `docs/validation.md`

Required target paths remain:

- `/etc/acftech-lamp-lab/app-config.php`
- `/var/www/html/index.php`

Expected first run: Python dependency, database, user, schema, row, protected config, and PHP page may change.  
Expected second run: no unexplained changes.  
Controlled row drift: exactly one row-management task corrects the value, followed by a clean run.

## Runtime secret contract

The playbook consumes `lamp_database_password`. The learner creates a strong unique lab password outside AI and stores it only through a temporary local runtime method outside Git.

Acceptable core-course pattern:

1. Create an ignored temporary variables file outside the repository or in an explicitly ignored location.
2. Restrict it to the learner account.
3. Load it with `--extra-vars @PATH_TO_IGNORED_FILE`.
4. Delete it or secure it after the work session.

Do not put the value in normal variables, shell history, command text, AI prompts, or validation evidence. Appendices A and B provide alternative sources.

## Phase 8A - Select and install dependencies

1. Select and record the Ansible Core-compatible exact `community.mysql` version.
2. Update `requirements.yml`.
3. Install the collection from the recorded source.
4. Add `python3-PyMySQL` to `lamp_packages` and run the package portion of the playbook.
5. Confirm the target Python interpreter can import PyMySQL.
6. Confirm local Unix-socket administrative access works without placing an administrative password in Git.
7. Verify the runtime secret source can define `lamp_database_password` without printing it.

Safe stopping point: dependencies and secret delivery are ready; no database objects have been created.

## Phase 8B - Plan, implement, and review

1. Document the database, user, privilege, table, and row plan.
2. Self-review the plan against the expected-state contract.
3. Implement without target execution:
   - Database creation with a purpose-built module
   - Localhost application user with `SELECT` only
   - Table creation with an approved database module or parameterized query
   - Query-before-insert/update row management for accurate changes
   - Protected PHP configuration with `no_log: true`
   - PDO query using a prepared statement
   - HTML-escaped database output and generic public errors
4. Run `git diff --check`, syntax check, and lint when available.
5. Review the complete diff and confirm no secret, privilege expansion, shell SQL, or new database appears.
6. Confirm the target is the isolated RHEL 9 development target.

Safe stopping point: implementation is locally validated and self-reviewed; no database execution has begun.

## Phase 8C - Execute, verify idempotence, and test drift

1. Run check mode with the temporary secret source.
2. Run the first real execution.
3. Confirm the page contains `Hello World from MariaDB`.
4. Run again with identical inputs and investigate every repeated change.
5. Change only the `welcome` row through the learner's local administrative process.
6. Run the playbook and confirm one row-management task corrects it.
7. Run again and require a clean result.

## Validation commands

```bash
git diff --check
ansible-galaxy collection install -r requirements.yml
ansible-playbook --syntax-check -i inventory/development.ini.example playbooks/deploy_lamp.yml
ansible-playbook --check --diff -i inventory/development.ini playbooks/deploy_lamp.yml --extra-vars @PATH_TO_IGNORED_SECRET_FILE
ansible-playbook -i inventory/development.ini playbooks/deploy_lamp.yml --extra-vars @PATH_TO_IGNORED_SECRET_FILE
```

Repeat the final command with identical inputs for idempotence.

## Checklist

- [ ] Exact collection version was learner-selected, recorded, and installed.
- [ ] `python3-PyMySQL` was added in Module 8, not Module 5.
- [ ] Unix-socket or other learner-selected administrative access was verified.
- [ ] Runtime password remained outside Git, AI, command text, and evidence.
- [ ] Database, table, row, user, and privilege match the expected-state contract.
- [ ] Complete implementation diff was reviewed before execution.
- [ ] First run passed.
- [ ] Second run has no unexplained changes.
- [ ] Controlled row drift was corrected and followed by a clean run.

## Completion evidence

Record pinned dependencies, secret-source method without the value, database identifiers, application privilege, first and second runs, drift correction, and final HTTP validation.

## Safe stopping point

Stop after the application reads the expected MariaDB value, the second run is clean, the drift exercise has converged, and temporary secret material is secured or removed.

## Resume instructions

Resume at the next incomplete phase. Reconfirm dependency versions, runtime secret availability, branch state, target identity, and the latest validation record.

## Continue to

`09-controlled-site-change-and-idempotence.md`
