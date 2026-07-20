# Revision 5 End-to-End Review

## Scope

This review followed the complete self-paced flow from prerequisites through Module 13 and then checked all appendices, starter files, learner-configuration templates, local-only completion, and optional remote publication.

## Review findings resolved from the rerun audit

- Confirmed the required starter learner-configuration template is present in `starter-files/course-config/` and included in package verification.
- Removed trailing whitespace and added an automated package-wide whitespace check.
- Made Codex optional throughout Modules 2–4, with another-code-assistant and manual alternatives.
- Made Module 1's authority order conditional on the policies that actually apply to the learner.
- Reworked Module 7 to identify and test a target-reachable source address and to gate all temporary work on the final file's SHA-256 checksum.
- Added explicit owner, mode, HTTP, SELinux enforcement, SELinux type, and AVC validation to Module 6.
- Added an objective point-level rubric and exact database row, page content, first-run, second-run, drift, and validation requirements to Module 13.
- Added a documented MariaDB collection-selection procedure based on the exact release's `requires_ansible` metadata and consistent namespace use.
- Added an automated equality check for the two learner-configuration template copies.
- Replaced remaining approval-oriented language in starter agent, rollback, inventory, Ansible configuration, and playbook skeleton files.

## Additional issues found during the end-to-end pass

### 1. Inventory group inconsistency

Several validation examples used the host pattern `development`, while the supplied inventory defines `lamp_servers`.

Resolution: all affected Module 6–8 ad hoc validation commands now use `lamp_servers`.

### 2. SELinux implementation was not explicit enough

Module 6 required Apache/PHP to read configuration under `/etc/acftech-lamp-lab`, but did not define a usable SELinux target state.

Resolution: the expected state now assigns `httpd_sys_content_t` only to the course-specific directory and protected configuration file and requires label and AVC validation under enforcing SELinux.

### 3. Module 9 lacked an exact expected-state contract

The two-page change described general behavior but did not define a stable heading, path, metadata, or precise drift expectation.

Resolution: Module 9 now defines the about-page heading, path, mode, navigation, first-run changes, clean second run, and one-file drift correction.

### 4. Starter files retained self-paced terminology defects

The example inventory, `ansible.cfg`, and playbook skeleton still referred to an approved handoff or authorization.

Resolution: these files now refer to learner-selected development values and to implementation logic not yet added.

### 5. MariaDB collection namespace lifecycle

The prior default used `community.mysql`, while current official Ansible documentation identifies `ansible.mysql` as the successor namespace.

Resolution: the current course template defaults to `ansible.mysql`; Module 8 requires the learner to verify the exact release's `requires_ansible` metadata and use one namespace consistently. Legacy course releases may retain their original namespace but must not mix FQCNs.

## Automated verification added

Run:

```bash
./tools/verify-course-package.sh
```

The script verifies:

- Required course and starter files exist.
- Root and starter configuration templates match.
- No trailing whitespace exists.
- Every core module has the standard ending sections in the required sequence.
- Blocking instructor-era phrases are absent.
- The starter repository can initialize `main`, ignore the working configuration, pass `git diff --cached --check`, commit, branch to `training/lamp-foundation`, and finish cleanly.

## Validation performed for this release

- Package verification script: passed.
- YAML parsing for all `.yml` files and Markdown front matter: passed.
- Markdown fenced-code balance: passed.
- Bash syntax check for every fenced `bash` block: passed.
- Module numbering and continuation-target review: passed.
- Starter repository Git sequence: passed.
- Learner configuration ignore behavior: passed.
- ZIP archive integrity: passed.

## Validation limitation

`ansible-playbook` and `ansible-lint` were not installed in the packaging environment, so the supplied starter playbook could not be executed through Ansible syntax or lint validation during packaging. Module 2 still requires the learner to perform the Ansible syntax check on the supported RHEL 9 control environment.

## Release assessment

No unresolved linear-flow or package-integrity blocker was found in this review. Environment-dependent behavior still requires the learner's RHEL 9 systems, especially SSH, privilege escalation, SELinux labels, target-to-control artifact connectivity, MariaDB administrative access, and the selected collection version.
