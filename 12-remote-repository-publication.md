---
title: Module 12 - Remote Repository Publication and Baseline Release
document_type: learner_module
version: 1.1
status: draft
owner: ACFTECH
module_number: 12
estimated_active_time: 35-50 minutes
operational_impact: local and approved remote repository change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 12 - Remote Repository Publication and Baseline Release

## Purpose

Publish the reviewed course-development branch and merge it into the already-existing `main` branch created in Module 2.

## Required governance handoff

The repository owner must supply:

- Provider and approved owner/group
- Repository name and visibility
- Authentication method
- Default/protected branch requirements
- Reviewer roles and approval count
- Merge strategy
- Tag creation permission
- Review-request submission process

Do not ask AI to decide these values.

## Branch precondition

Module 2 committed the initial starter baseline on `main` before creating `training/lamp-foundation`. Confirm:

```bash
git rev-parse main
git merge-base --is-ancestor main training/lamp-foundation
```

Both commands must succeed before publication.

## Workflow

1. Run the final application twice and record a clean second run.
2. Review tracked, untracked, ignored, and historical content for prohibited data.
3. Create an approved empty remote repository through the human-controlled process.
4. Add the remote without embedded credentials and verify it.
5. Push only `training/lamp-foundation` initially.
6. Complete the authorized review and resolve findings on that branch.
7. Open a merge request or pull request targeting the existing `main` branch.
8. Merge with the supplied strategy and preserve `training/lamp-foundation`.
9. Protect or confirm controls on `main`.
10. Tag the reviewed `main` commit as `course-1-lamp-baseline-v1` when authorized.

## Human review gates

- Publication readiness review before adding the remote
- Remote repository governance review before push
- Training-branch content review before merge
- Tag approval before tag creation/push

## Checklist

- [ ] Repository governance handoff is complete.
- [ ] `main` exists locally from Module 2.
- [ ] Sensitive-data and history reviews are complete.
- [ ] Remote URL contains no credentials.
- [ ] Only the training branch was pushed initially.
- [ ] Required reviewers approved the branch.
- [ ] Merge targeted existing `main`.
- [ ] Training branch was preserved.
- [ ] Branch controls were reviewed.
- [ ] Baseline tag points to approved `main`.

## Safe stopping point

Stop only when local `main`, `origin/main`, and the approved tag match, and the working tree is clean.

## Resume instructions

Fetch branches and tags, switch to `main`, pull with `--ff-only`, verify remote references, then continue to Module 13.
