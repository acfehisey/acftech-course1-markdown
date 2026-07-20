---
title: Module 9 - Controlled Site Change and Idempotence
document_type: learner_module
version: 1.0
status: draft
owner: ACFTECH
module_number: 9
estimated_active_time: 35-45 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 9 - Controlled Site Change and Idempotence

## Purpose

Add a second PHP page and two-way navigation to demonstrate that an idempotent playbook changes the target once when desired state changes, then remains stable.

## Learning objectives

- Add `about.php` through a template.
- Preserve the database-backed home page.
- Validate both pages and links.
- Compare baseline, first change run, second run, and drift correction.

## Governing safety boundaries

- The mandatory course safety rules apply to every learner. ACF/HHS personnel must also follow current internal policy available through their normal access; other learners follow their own applicable policy.
- Do not provide AI systems with credentials, secrets, PII, PHI, production data, private inventory, restricted host information, or protected configuration content.
- Use only learner-confirmed, isolated RHEL 9 development systems. Do not run course automation against production or pre-production.
- Require learner self-review before implementation, target execution, deployment, or publication.
- Keep SELinux enabled. Do not disable certificate validation, SSH host-key validation, or FIPS controls to make an exercise pass.
- The systems are FIPS-enabled. Use SHA-256 or another specifically approved FIPS-compatible algorithm; do not use MD5.
- Prefer small, reviewable changes. Include validation, second-run idempotence evidence, rollback guidance, and a safe stopping point.


## Expected-state contract

Required files changed:

- `vars/lamp.yml`
- `playbooks/deploy_lamp.yml`
- `templates/index.php.j2`
- `templates/about.php.j2`
- `docs/validation.md`

Required target path: `/var/www/html/about.php`, `root:root`, mode `0644`.

Required static about-page heading: `About the ACFTECH Course 1 LAMP Lab`.

Required navigation:

- Home page links to `/about.php`.
- About page links to `/`.

Expected first change run: `index.php` and `about.php` may report `changed`; database, packages, services, protected configuration, and handlers remain stable.

Expected second run: no unexplained changes.

Controlled drift: editing only `/var/www/html/about.php` causes only the about-page template task to correct it, followed by a clean run.

## Workflow

### 1. Establish a clean baseline

Run the existing playbook and record no unexplained changes before editing.

### 2. Implement the bounded change

Add minimal about-page variables, update the home template link, create `about.php.j2`, and add one template task without an Apache notification.

### 3. Validate both pages

Use read-only URI tasks to require status 200, database-backed home content, the about link, about-page content, and the return link.

### 4. Demonstrate idempotence

The first change run changes only the two pages. The second run reports both as `ok`. Manually drift the about page, run the playbook to correct it, then run again cleanly.

## Validation and evidence

- First change run and second run compared task by task.
- No database, service, or handler change occurs.
- Controlled site drift is corrected.

## Checklist

- [ ] Required inputs and learner configuration values are available.
- [ ] The proposed change was reviewed before implementation or execution.
- [ ] Local validation completed.
- [ ] Target changes, when applicable, were run only on the learner-confirmed development system.
- [ ] Second-run idempotence was checked when the module changes target state.
- [ ] Validation evidence and milestone status are recorded.

## Completion evidence

- Controlled site-change milestone committed.

## Safe stopping point

Stop only when the working tree is clean or deliberately documented, target state is understood, no secret-bearing temporary material remains, and the required validation evidence has been recorded.

## Resume instructions

Return to the learner repository, confirm the active branch and `git status`, review the latest module evidence, and resume at the first unchecked item.

## Continue to

`10-validation-debugging-and-ai-review.md`
