---
title: Module 2 - RHEL 9, VS Code, Git, and Codex Setup
document_type: learner_module
version: 1.1
status: draft
owner: ACFTECH
module_number: 2
estimated_active_time: 35-40 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 2 - RHEL 9, VS Code, Git, and Codex Setup

## Purpose

Create the separate learner lab repository from scratch and copy the complete initial configuration from this course package.

## Required inputs

- Completed prerequisite handoff
- Access to this course package’s `starter-files/` directory
- Approved RHEL 9 control environment

## 1. Create the learner repository on `main`

```bash
mkdir -p ~/work/training/rhel9-lamp-ansible-lab
cd ~/work/training/rhel9-lamp-ansible-lab
git init --initial-branch=main
```

Do **not** create the training branch yet.

## 2. Copy the provided starter files

From the course-content package, copy the contents of `starter-files/` into the new repository root. Preserve hidden files and directory structure.

Example when the package is available at `~/course/acftech-course1-markdown`:

```bash
cp -a ~/course/acftech-course1-markdown/starter-files/. \
  ~/work/training/rhel9-lamp-ansible-lab/
```

The resulting tree must include:

```text
AGENTS.md
.gitignore
.gitattributes
README.md
ansible.cfg
requirements.yml
inventory/development.ini.example
playbooks/deploy_lamp.yml
vars/lamp.yml
templates/index.php.j2
templates/app-config.php.j2
docs/design.md
docs/prompt-plan.md
docs/validation.md
docs/rollback.md
```

Do not hand-create different versions of these files unless the course owner publishes a reviewed update.

## 3. Review every initial file

```bash
find . -maxdepth 3 -type f -print | sort
git diff --no-index /dev/null AGENTS.md || true
```

Confirm:

- The example inventory contains placeholders only.
- Real inventory is ignored.
- `ansible.cfg` starts with `become = False` because no target-changing work is authorized yet.
- The playbook skeleton uses `become: false` and performs only a debug task.
- `requirements.yml` contains approved-value placeholders for Module 8.

## 4. Validate the local baseline

```bash
ansible --version
git status --short
ansible-playbook \
  --syntax-check \
  -i inventory/development.ini.example \
  playbooks/deploy_lamp.yml
```

No target connection is required.

## 5. Human review gate: initial baseline

Submit the file tree and staged diff through the review mechanism in the prerequisite handoff. Do not commit until the reviewer confirms that the supplied starter files were copied without unapproved changes.

## 6. Commit the initial baseline on `main`

```bash
git add .
git diff --staged --check
git diff --staged
git commit -m "course: initialize RHEL 9 Ansible workspace"
```

Confirm `main` now has a commit:

```bash
git branch --show-current
git rev-parse main
```

## 7. Create the course-development branch

```bash
git switch -c training/lamp-foundation
```

This fixes the publication dependency: `main` exists before later review requests target it.

## 8. Bound Codex

Open only the learner repository. Ask Codex to inspect without modifying files, connecting to targets, adding remotes, generating credentials, staging, or committing.

## Checklist

- [ ] Learner repository was created separately from the course-content repository.
- [ ] All files were copied from `starter-files/`.
- [ ] Hidden files were preserved.
- [ ] Syntax check passed.
- [ ] Human review approved the initial baseline.
- [ ] Initial commit exists on `main`.
- [ ] `training/lamp-foundation` was created from the committed `main` baseline.
- [ ] No remote exists.

## Completion evidence

- `git rev-parse main` succeeds.
- `git log --all --oneline` shows the initial commit on both `main` and the new training branch.
- Working tree is clean.

## Safe stopping point

Stop after switching to `training/lamp-foundation` with a clean working tree.

## Resume instructions

```bash
cd ~/work/training/rhel9-lamp-ansible-lab
git status
git branch --show-current
git log --all --oneline --decorate -3
```

Continue to `03-effective-automation-prompts.md`.
