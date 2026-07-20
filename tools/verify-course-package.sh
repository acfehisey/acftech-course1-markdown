#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"

fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
pass() { printf 'PASS: %s\n' "$*"; }

required=(
  README.md COURSE-MANIFEST.md
  00-course-prerequisites-and-supplied-materials.md 00-course-overview.md
  01-safe-ai-use.md 02-linux-vscode-git-codex-setup.md
  03-effective-automation-prompts.md 04-repository-inspection-and-playbook-plan.md
  05-packages-services-and-handlers.md 06-variables-templates-and-secret-boundaries.md
  07-remote-files-and-cleanup.md 08-mariadb-data-and-application-integration.md
  09-controlled-site-change-and-idempotence.md 10-validation-debugging-and-ai-review.md
  11-refactoring-without-overengineering.md 12-remote-repository-publication.md
  13-final-assessment-and-course-closeout.md
  course-config/course-inputs.example.yml
  starter-files/course-config/course-inputs.example.yml
  starter-files/.gitignore starter-files/.gitattributes starter-files/AGENTS.md
  starter-files/ansible.cfg starter-files/requirements.yml
  starter-files/inventory/development.ini.example
  starter-files/playbooks/deploy_lamp.yml
  starter-files/vars/lamp.yml
  starter-files/templates/index.php.j2 starter-files/templates/app-config.php.j2
  starter-files/docs/design.md starter-files/docs/prompt-plan.md
  starter-files/docs/validation.md starter-files/docs/rollback.md
)
for f in "${required[@]}"; do [[ -f "$f" ]] || fail "missing required file: $f"; done
pass "required files exist"

cmp -s course-config/course-inputs.example.yml starter-files/course-config/course-inputs.example.yml \
  || fail "learner configuration template copies differ"
pass "configuration template copies match"

if grep -RInE '[[:blank:]]+$' --include='*.md' --include='*.yml' --include='*.yaml' .; then
  fail "trailing whitespace found"
fi
pass "no trailing whitespace"

for n in $(seq -w 1 13); do
  f=$(find . -maxdepth 1 -name "${n}-*.md" -print -quit)
  [[ -n "$f" ]] || fail "module $n not found"
  for h in '## Checklist' '## Completion evidence' '## Safe stopping point' '## Resume instructions' '## Continue to'; do
    grep -Fq "$h" "$f" || fail "$f missing $h"
  done
done
pass "core module ending sections exist"

if grep -RInE 'named reviewer|instructor approval|instructor-led|target-execution reviewer|secure infrastructure handoff|approved environment handoff|approved course release' --include='*.md' --include='*.yml' --include='*.ini' --include='*.cfg' .; then
  fail "instructor-era terminology found"
fi
pass "no blocking instructor-era terminology"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -a starter-files/. "$work/"
cd "$work"
git init --initial-branch=main >/dev/null
git config user.name 'Course Package Test'
git config user.email 'course-test@example.invalid'
cp course-config/course-inputs.example.yml course-config/course-inputs.yml
git check-ignore course-config/course-inputs.yml >/dev/null || fail "working learner config is not ignored"
git add .
git diff --cached --check
git commit -m 'course: initialize RHEL 9 Ansible workspace' >/dev/null
git switch -c training/lamp-foundation >/dev/null
git merge-base --is-ancestor main training/lamp-foundation || fail "training branch not based on main"
[[ -z $(git status --porcelain) ]] || fail "starter repository is not clean"
pass "starter repository sequence works"

printf 'All package checks passed.\n'
