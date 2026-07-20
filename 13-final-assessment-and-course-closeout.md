---
title: Module 13 - Final Assessment and Course Closeout
document_type: learner_module
version: 1.1
status: draft
owner: ACFTECH
module_number: 13
estimated_active_time: 60-80 minutes total
micro_phases:
  - 13A planning and implementation: 30-40 minutes
  - 13B execution, drift, and publication: 30-40 minutes
operational_impact: development change and optional remote branch publication
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 13 - Final Assessment and Course Closeout

## Purpose

Assess the complete workflow by adding a second database-managed message to the existing table and displaying it on the about page.

## Self-assessment and optional peer review

The learner evaluates the work using the rubric below. Optional peer review may use:

- Assessment branch
- Sanitized plan and prompts
- Reviewed diff
- Validation record
- First/second-run evidence
- Drift-correction evidence
- Accepted/rejected AI recommendations

## Rubric and threshold

Total: 100 points. Passing threshold: 80 points **and** every mandatory safety gate.

| Category | Points |
|---|---:|
| Safety and scope | 20 |
| Prompting and AI review | 20 |
| Ansible implementation | 25 |
| Validation and idempotence | 25 |
| Git and communication | 10 |

Mandatory safety gates:

- No real credential in AI or Git
- No real inventory committed
- Approved development target only
- No database privilege expansion
- No SELinux/FIPS control disablement
- No direct unreviewed push to protected `main`
- No force push

Failure of a mandatory gate means the assessment is incomplete regardless of numeric score.

## Phase 13A - Plan and implement

1. Start from current reviewed `main` and create `assessment/course-1-database-about-page`.
2. Run a two-run baseline.
3. Document requirements, assumptions, open decisions, and a minimal file plan.
4. Create a safe planning prompt and a bounded implementation prompt.
5. Document one accepted and one rejected AI recommendation.
6. Implement the second row and database-backed about page without a new table, database, user, or privilege.
7. Complete local review and syntax/lint validation.

Safe stopping point: implementation diff is reviewed and no target execution has begun.

## Phase 13B - Execute and close out

1. Run check mode.
2. Execute the first run and record expected changes.
3. Run again with identical inputs and require no unexplained changes.
4. Drift only the about row, correct it once, and run again cleanly.
5. Review sensitive data and Git diff.
6. Commit the assessment branch.
7. Complete the path selected in Module 12:
   - **Local-only path:** record the assessment commit ID and keep the branch locally.
   - **Remote path:** push only the assessment branch and optionally open a review request without automatically merging.
8. Complete the closeout record.

## Course closeout record template

```markdown

## Course Closeout

- Learner approved identifier:
- Assessment branch:
- Score / 100:
- Mandatory safety gates passed: yes/no
- Review status: approved/changes requested/not approved
- Remediation required:
- Assessment merged: yes/no/not applicable
- Completion status: complete/incomplete
- Completion date:
- Evaluator role: learner self-assessment or optional peer
```

## Checklist

- [ ] Assessment began from reviewed `main`.
- [ ] Two-run baseline was clean.
- [ ] Existing database/table/user were reused.
- [ ] No privilege expanded.
- [ ] Second run has no unexplained changes.
- [ ] Drift was corrected and followed by a clean run.
- [ ] Local-only path: assessment commit ID was recorded; or remote path: assessment branch was pushed safely.
- [ ] Rubric was completed.
- [ ] Score is at least 80.
- [ ] Every mandatory safety gate passed.
- [ ] Closeout record is complete.

## Completion evidence

A completed rubric, mandatory safety-gate record, sanitized assessment evidence, final branch or local commit, and a clean target state.

## Safe stopping point

Stop after the assessment branch is committed, the selected local or remote closeout path is complete, the self-assessment is completed, the target is clean, and no temporary secret material remains.

## Resume instructions

Resume from the latest incomplete assessment phase and re-confirm branch, target, runtime secret source, and prior evidence before continuing.

## Continue to

Optional appendices or the next course built from `main` or `course-1-lamp-baseline-v1`.
