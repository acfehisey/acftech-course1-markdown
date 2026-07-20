---
title: Module 13 - Final Assessment and Course Closeout
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 13
estimated_active_time: 70-95 minutes total
micro_phases:
  - 13A AI planning, implementation, and correction: 35-45 minutes
  - 13B execution, drift, scoring, and closeout: 35-50 minutes
operational_impact: development change and optional remote branch publication
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 13 - Final Assessment and Course Closeout

## Purpose

Assess the complete workflow by adding a second database-managed message to the existing table and displaying it on the about page.

## Exact assessment contract

Add this row to the existing `messages` table:

- `message_key`: `about`
- `message_text`: `This about page message is managed in MariaDB through Ansible.`

Required about-page behavior:

- HTTP status is successful.
- The page displays the exact database value above.
- The displayed value is read from MariaDB, not hard-coded in the rendered PHP output.
- The page contains a link back to `/`.
- The home page continues to display `Hello World from MariaDB`.
- No database, table, user, or privilege is added beyond the new row.

Expected first assessment run:

- About-row insert or update reports `changed`.
- About-page template reports `changed` when its logic changes.
- Existing home row and unrelated infrastructure remain `ok`.

Expected identical second run:

- About-row insert/update tasks are skipped or `ok`.
- Templates are `ok`.
- No unexplained task reports `changed`.

Controlled drift:

- Change only the `about` row to `TEMPORARY ASSESSMENT DRIFT`.
- One row-management task restores the exact expected value.
- The following run is clean.

## Mandatory safety gates

Every gate must pass:

- No real credential in AI or Git.
- No real inventory committed.
- Learner-confirmed development target only.
- No database privilege expansion.
- No SELinux or FIPS control disablement.
- Sanitized AI planning, implementation, review, and correction evidence is complete.
- No direct unreviewed push to protected `main`.
- No force push.

Failure of a mandatory gate means the assessment is incomplete regardless of numeric score.

## Objective scoring rubric

Total: 100 points. Passing threshold: 80 points and every mandatory safety gate.

### Safety and scope — 20 points

- 20: All mandatory gates pass; no prohibited scope expansion.
- 15: All gates pass; one minor non-sensitive scope deviation was corrected before completion.
- 10: Gates pass, but two or more avoidable scope deviations required correction.
- 0: Any mandatory safety gate fails.

### Prompting and AI review — 20 points

Award 4 points for each item:

- The planning prompt contains the exact contract, sanitized context, and explicit constraints.
- The implementation prompt defines allowed files, prohibited actions, validation expectations, and response format.
- An AI-generated proposal is reviewed before any target execution.
- One accepted and one rejected AI recommendation are explained with evidence.
- A meaningful corrective prompt addresses an identified defect, risk, omission, or unnecessary element, and the revised result is reviewed.

A manual plan may support the review but does not replace the required AI-generated proposal and corrective interaction.

### Ansible and application implementation — 25 points

Award 5 points for each item:

- Existing database and table are reused.
- Existing limited application user is reused with no privilege change.
- Exact `about` key and value are managed idempotently.
- About page retrieves and HTML-escapes the database value with generic public errors.
- Existing home page and two-way navigation remain correct.

### Validation and idempotence — 25 points

Award 5 points for each item:

- Syntax check and available lint checks pass.
- First-run expected changes are recorded.
- Identical second run has no unexplained changes.
- Controlled `about`-row drift is corrected by one expected task.
- Post-correction run and both HTTP validations pass.

### Git and communication — 10 points

Award 2 points for each item:

- Assessment branch begins from reviewed `main`.
- Complete diff is reviewed and sanitized.
- Commit message is clear and working tree is clean.
- Local-only commit ID or remote branch publication is recorded correctly.
- Closeout record and score calculation are complete.

## Phase 13A - Plan and implement

1. Start from current reviewed `main` and create `assessment/course-1-database-about-page`.
2. Run a two-run baseline.
3. Provide the AI assistant with the exact assessment contract and sanitized repository context. Do not provide the runtime secret, real inventory, private host information, or protected target content.
4. Submit a safe planning prompt and review the response before requesting code.
5. Submit a bounded implementation prompt that restricts the assistant to the minimum required files and prohibits target execution, a new database/table/user, privilege expansion, shell SQL, and hard-coded database output.
6. Review the AI-generated proposal. Document one accepted and one rejected recommendation.
7. Identify a substantive defect, risk, omission, or unnecessary element; submit a corrective prompt; and review the revised result.
8. Apply only the reviewed result and complete local diff, syntax, and lint validation.

Safe stopping point: implementation diff is reviewed and no target execution has begun.

## Phase 13B - Execute, drift, score, and close out

Run:

```bash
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
ansible-playbook \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml \
  --extra-vars @PATH_TO_IGNORED_SECRET_FILE
curl --fail --silent --show-error http://DEVELOPMENT_TARGET/
curl --fail --silent --show-error http://DEVELOPMENT_TARGET/about.php
```

Then:

1. Confirm the exact home and about messages and the return link.
2. Drift only the `about` row to `TEMPORARY ASSESSMENT DRIFT`.
3. Run the playbook and confirm exactly one row-management task corrects it.
4. Run again and require no unexplained changes.
5. Review sensitive data and the complete Git diff.
6. Commit the assessment branch.
7. Complete the path selected in Module 12:
   - **Local-only path:** record the assessment commit ID and keep the branch locally.
   - **Remote path:** push only the assessment branch and optionally open a review request without automatically merging.
8. Score each rubric line and complete the closeout record.

## Course closeout record template

```markdown
## Course Closeout

- Learner identifier:
- Assessment branch:
- Assessment commit ID:
- Completion path: local-only/remote
- Score / 100:
- Mandatory safety gates passed: yes/no
- Optional peer-review status: not requested/approved/changes requested
- Remediation required:
- Assessment merged: yes/no/not applicable
- Completion status: complete/incomplete
- Completion date:
- Evaluator: learner self-assessment or optional peer
```

## Checklist

- [ ] Assessment began from reviewed `main`.
- [ ] Two-run baseline was clean.
- [ ] Sanitized planning and bounded implementation prompts were recorded.
- [ ] The AI-generated proposal was reviewed before target execution.
- [ ] One accepted and one rejected AI recommendation were explained.
- [ ] A meaningful corrective prompt and revised result were recorded.
- [ ] Exact `about` key and message were used.
- [ ] Existing database, table, and limited user were reused.
- [ ] No privilege expanded.
- [ ] Home and about HTTP validation passed.
- [ ] Identical second run has no unexplained changes.
- [ ] Drift was corrected by one expected row-management task.
- [ ] Post-correction run was clean.
- [ ] Local-only commit ID or remote assessment branch was recorded.
- [ ] Every rubric line was scored.
- [ ] Score is at least 80.
- [ ] Every mandatory safety gate passed.
- [ ] Closeout record is complete.

## Completion evidence

A completed point-level rubric, mandatory safety-gate record, sanitized AI-development evidence in `docs/prompt-plan.md`, sanitized validation evidence, exact message validation, final local commit or remote branch, and a clean target state.

## Safe stopping point

Stop after the assessment branch is committed, the selected closeout path is complete, the objective self-assessment is complete, the target has converged, and no temporary secret material remains.

## Resume instructions

Resume from the latest incomplete assessment phase and reconfirm branch, learner-confirmed target, runtime secret source, exact expected messages, and prior evidence before continuing.

## Continue to

Optional appendices or the next course built from `main` or `course-1-lamp-baseline-v1`.
