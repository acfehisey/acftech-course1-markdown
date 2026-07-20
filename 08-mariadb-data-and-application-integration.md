---
title: Module 8 - MariaDB Data and PHP Integration
document_type: learner_module
version: 3.0
status: draft
owner: ACFTECH
module_number: 8
estimated_active_time: 75-105 minutes total
micro_phases:
  - 8A dependency and secret readiness: 25-35 minutes
  - 8B AI plan, implement, correct, and review: 25-35 minutes
  - 8C execute, idempotence, and drift: 25-35 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 8 - MariaDB Data and PHP Integration

## Purpose

Complete the database-backed application using a pinned MariaDB collection and a local runtime secret process that keeps the secret outside Git, AI, command arguments, and validation evidence.

## Expected-state contract

Required dependency decisions:

- Record the installed `ansible-core` version.
- Select one exact MariaDB collection version after checking its documented `requires_ansible` value.
- Record the collection name, exact version, source, documentation URL, and compatibility evidence in the ignored learner configuration.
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

Expected first run: Python dependency, database, user, schema, row, protected config, and PHP page may change.

Expected second run: no unexplained changes.

Controlled row drift: exactly one row-management task corrects the value, followed by a clean run.

## Runtime secret contract

The playbook consumes `lamp_database_password`. The learner creates a strong unique lab password outside AI and stores it only through a temporary local runtime method outside Git.

Core-course pattern:

1. Create a temporary variables file in an explicitly ignored location such as `~/.config/acftech-course1/runtime-secrets.yml`.
2. Restrict it to the learner account with mode `0600`.
3. Load it with `--extra-vars @PATH_TO_IGNORED_SECRET_FILE`.
4. Secure or remove it after the work session.

Do not put the value in normal variables, shell history, command text, AI prompts, or validation evidence. Appendices A and B provide alternative sources.

## Phase 8A - Select and install dependencies

### 1. Record the controller version

```bash
ansible --version
ansible-galaxy --version
python3 --version
```

Record the `ansible-core` version in `course-config/course-inputs.yml`.

### 2. Select a compatible collection version

Use the official collection documentation or the installed collection's `meta/runtime.yml` as the authority for `requires_ansible`.

Selection procedure:

1. Choose the collection name used by the course release. Existing course code may use `community.mysql`; newer releases may use its successor namespace.
2. Open the official collection documentation for the exact candidate release.
3. Confirm its documented supported `ansible-core` range includes the installed controller version.
4. Confirm the required modules exist: database, user, query, and information modules.
5. Pin the exact version in `requirements.yml`; do not use an open range or `latest`.
6. Install the pinned version.
7. Inspect installed metadata and record the evidence:

```bash
ansible-galaxy collection list
ansible-doc -l | grep -E '(community|ansible)\.mysql'
find ~/.ansible/collections/ansible_collections -path '*/mysql/meta/runtime.yml' -print -exec cat {} \;
```

If the collection documentation indicates a namespace migration or deprecation, use one namespace consistently throughout `requirements.yml` and the playbook. Do not mix redirected and current FQCNs.

### 3. Install and verify target Python support

Add `python3-PyMySQL` to `lamp_packages`, run the package portion of the playbook, then verify:

```bash
ansible lamp_servers -i inventory/development.ini \
  -m ansible.builtin.command \
  -a "python3 -c 'import pymysql; print(pymysql.__version__)'"
```

This command is a read-only validation check, not an implementation substitute.

### 4. Confirm administrative and runtime-secret readiness

Confirm local Unix-socket administrative access works without storing an administrative password in Git. Confirm the temporary secret source defines `lamp_database_password` without printing it.

Safe stopping point: dependencies and secret delivery are ready; no database objects have been created.

## Phase 8B - Plan, implement, and review

1. Give the AI assistant the expected-state contract, dependency decision, and sanitized current files. Never provide the runtime password, real inventory, private host data, or protected target content.
2. Ask for a database, user, privilege, table, row, protected-configuration, and PHP integration plan without code.
3. Self-review the plan against the expected-state and runtime-secret contracts.
4. Request a proposed diff limited to the required files. Require the proposal to implement without target execution:
   - Database creation with a purpose-built module
   - Localhost application user with `SELECT` only
   - Table creation with the selected collection's query module or another reviewed purpose-built method
   - Query-before-insert/update row management for accurate changes
   - Protected PHP configuration with `no_log: true`
   - PDO query using a prepared statement
   - HTML-escaped database output and generic public errors
5. Review the proposal for secrets, privilege expansion, shell SQL, non-idempotent queries, unsafe public errors, and unnecessary database objects. Record one accepted and one rejected recommendation.
6. Issue a meaningful corrective prompt for a defect, risk, omission, or unnecessary element and review the revised result before applying it.
7. Run `git diff --check`, syntax check, and lint when available.
8. Review the complete diff and confirm no secret, privilege expansion, shell SQL, or new database appears.
9. Confirm the target is the learner-confirmed isolated RHEL 9 development target.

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
ansible-playbook --syntax-check \
  -i inventory/development.ini.example \
  playbooks/deploy_lamp.yml
ansible-playbook --check --diff \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml \
  --extra-vars @PATH_TO_IGNORED_SECRET_FILE
ansible-playbook \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml \
  --extra-vars @PATH_TO_IGNORED_SECRET_FILE
curl --fail --silent --show-error http://DEVELOPMENT_TARGET/
```

Repeat the final playbook command with identical inputs for idempotence.

## Checklist

- [ ] Installed `ansible-core` version was recorded.
- [ ] Exact collection name and version were pinned.
- [ ] Official compatibility evidence was recorded.
- [ ] One collection namespace is used consistently.
- [ ] `python3-PyMySQL` was added in Module 8, not Module 5.
- [ ] Unix-socket or other learner-selected administrative access was verified.
- [ ] Runtime password remained outside Git, AI, command text, and evidence.
- [ ] Sanitized planning and bounded implementation prompts were recorded.
- [ ] An AI-generated proposal and meaningful corrective prompt were reviewed.
- [ ] One accepted and one rejected recommendation were explained.
- [ ] Database, table, row, user, and privilege match the expected-state contract.
- [ ] Complete implementation diff was reviewed before execution.
- [ ] First run passed.
- [ ] Second run has no unexplained changes.
- [ ] Controlled row drift was corrected and followed by a clean run.

## Completion evidence

Record the AI-development evidence in `docs/prompt-plan.md`. Record controller version, pinned collection name/version, compatibility evidence, secret-source method without the value, database identifiers, application privilege, first and second runs, drift correction, and final HTTP validation.

## Safe stopping point

Stop after the application reads the expected MariaDB value, the second run is clean, the drift exercise has converged, and temporary secret material is secured or removed.

## Resume instructions

Resume at the next incomplete phase. Reconfirm dependency versions, runtime secret availability, branch state, target identity, and the latest validation record.

## Continue to

`09-controlled-site-change-and-idempotence.md`
