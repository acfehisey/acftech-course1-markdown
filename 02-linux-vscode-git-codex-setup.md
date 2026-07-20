---
title: Module 2 - RHEL 9, VS Code, Git, and Codex Setup
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 2
estimated_active_time: 35-45 minutes
operational_impact: local only
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 2 - RHEL 9, VS Code, Git, and Codex Setup

## Purpose

Create the learner lab repository from scratch and copy the complete initial configuration from this course package.

## 1. Confirm the control environment

On RHEL 9:

```bash
cat /etc/redhat-release
git --version
python3 --version
ansible --version
```

When using Windows, complete Appendix C before continuing. Git and VS Code may run on Windows, but Ansible commands must run on the RHEL 9 control environment. Appendix C defines the authoritative working tree and pre-publication synchronization method.

## 2. Configure VS Code or another editor

Open the course-content package and verify that hidden files are visible. When using VS Code:

- Open the learner repository folder after it is created.
- Enable Workspace Trust only for the course repository.
- Use Source Control or Git Bash for Git operations.
- Use a RHEL 9 terminal for Ansible operations.
- Confirm the terminal environment before running commands.

Codex is optional, but use of an AI assistant is required in the designated development exercises. ChatGPT or another code assistant is acceptable when it can follow the same repository, safety, and review boundaries. Restrict the assistant to sanitized learner-repository context and begin with read-only inspection. A manual plan may be prepared during a temporary assistant outage, but it does not replace the required AI-generated proposal and correction evidence.

## 3. Create the learner repository on `main`

```bash
mkdir -p ~/work/training/rhel9-lamp-ansible-lab
cd ~/work/training/rhel9-lamp-ansible-lab
git init --initial-branch=main
```

Do not create the training branch yet.

## 4. Copy the provided starter files

Copy the contents of `starter-files/` into the repository root, preserving hidden files:

```bash
cp -a ~/course/acftech-course1-markdown/starter-files/.   ~/work/training/rhel9-lamp-ansible-lab/
```

Expected tree:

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
course-config/course-inputs.example.yml
```

## 5. Create the ignored learner configuration

From the new learner repository:

```bash
cp course-config/course-inputs.example.yml course-config/course-inputs.yml
git check-ignore -v course-config/course-inputs.yml
```

Edit only non-secret learner selections. Keep real target identifiers and all secrets out of the file.

## 6. Review and stage the initial baseline

```bash
find . -maxdepth 3 -type f -print | sort
git status --short
git add .
git diff --staged --check
git diff --staged
```

Self-review the staged diff before committing. Confirm that the example inventory contains placeholders only, real inventory is ignored, `become` is disabled, and no secret is present.

## 7. Validate locally

```bash
ansible-playbook   --syntax-check   -i inventory/development.ini.example   playbooks/deploy_lamp.yml
```

No target connection is required.

## 8. Commit `main`, then create the training branch

```bash
git commit -m "course: initialize RHEL 9 Ansible workspace"
git switch -c training/lamp-foundation
```

Confirm:

```bash
git rev-parse main
git merge-base --is-ancestor main training/lamp-foundation
git status
```

## Checklist

- [ ] RHEL 9, Git, Python, and Ansible readiness checks passed.
- [ ] Editor and terminal roles are clear.
- [ ] An AI assistant is available for the designated development exercises.
- [ ] All starter files were copied with hidden files preserved.
- [ ] The ignored learner configuration was created and confirmed untracked.
- [ ] The staged diff was reviewed before commit.
- [ ] The initial commit exists on `main`.
- [ ] `training/lamp-foundation` was created from that commit.
- [ ] The working tree is clean.

## Completion evidence

The commit graph shows one initial commit reachable from both `main` and `training/lamp-foundation`, with the training branch checked out.

## Safe stopping point

Stop with a clean working tree on `training/lamp-foundation`.

## Resume instructions

Open the learner repository and run `git status`, `git branch --show-current`, and `git log -3 --oneline --decorate`.

## Continue to

`03-effective-automation-prompts.md`
