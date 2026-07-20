---
title: Module 12 - Remote Repository Publication and Baseline Release
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 12
estimated_active_time: 35-55 minutes
operational_impact: local and optional remote repository change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 12 - Remote Repository Publication and Baseline Release

## Purpose

Optionally publish the learner repository and establish `main` as the stable Course 1 baseline. A local-only completion path is valid when no remote is available.

## Branch precondition

```bash
git rev-parse main
git merge-base --is-ancestor main training/lamp-foundation
```

Both commands must succeed.

## 1. Complete publication readiness review

Run the playbook twice, confirm a clean second run, review tracked/untracked/ignored files, and search current files and history for secrets, private inventory, keys, tokens, and restricted data.

## 2. Choose a path

### Path A - Local-only baseline

Merge locally and tag:

```bash
git switch main
git merge --no-ff training/lamp-foundation
git tag -a course-1-lamp-baseline-v1 -m "Course 1 RHEL 9 LAMP Ansible baseline"
```

### Path B - Remote publication

Create an empty remote under the learner's control. Add it without embedded credentials.

Push `main` first so the remote target branch exists:

```bash
git remote add origin REMOTE_URL
git push --set-upstream origin main
```

Then push the training branch:

```bash
git switch training/lamp-foundation
git push --set-upstream origin training/lamp-foundation
```

Review the remote diff. Open a pull request or merge request targeting `main`, or merge locally and push `main` when the repository is personally controlled and no review workflow is available. Preserve `training/lamp-foundation`.

Tag the final reviewed `main` commit and push only that tag:

```bash
git switch main
git pull --ff-only
git tag -a course-1-lamp-baseline-v1 -m "Course 1 RHEL 9 LAMP Ansible baseline"
git push origin course-1-lamp-baseline-v1
```

## Checklist

- [ ] Local `main` exists from Module 2.
- [ ] Sensitive-data and history reviews are complete.
- [ ] I selected local-only or remote publication.
- [ ] For remote publication, `main` was pushed before the training branch.
- [ ] The reviewed training changes were merged into `main`.
- [ ] `training/lamp-foundation` was preserved.
- [ ] The baseline tag points to the final `main` commit.
- [ ] The working tree is clean.

## Completion evidence

Record the selected path, final `main` commit, tag commit, sensitive-data review result, and remote references when applicable.

## Safe stopping point

Stop when local `main` and the baseline tag match. For Path B, also require `origin/main` to match.

## Resume instructions

Fetch branches and tags when a remote exists, switch to `main`, and verify the baseline references.

## Continue to

`13-final-assessment-and-course-closeout.md`
