---
title: Module 7 - Remote Files, FIPS Checksums, and Cleanup
document_type: learner_module
version: 3.0
status: draft
owner: ACFTECH
module_number: 7
estimated_active_time: 40-55 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 7 - Remote Files, FIPS Checksums, and Cleanup

## Purpose

Create a harmless non-executable training artifact, serve it from the learner's RHEL 9 control environment, validate it with SHA-256, place it safely, and avoid repeated temporary work after the final artifact is correct.

## Expected-state contract

Artifact content:

```text
ACFTECH Course 1 harmless training artifact
```

Artifact filename: `course1-training-artifact.txt`

Final target path: `/opt/acftech/course1/course1-training-artifact.txt`

Checksum: learner-calculated SHA-256, exactly 64 hexadecimal characters.

The artifact must never be executed.

Required files changed:

- `course-config/course-inputs.yml` — ignored learner record
- `vars/lamp.yml`
- `playbooks/deploy_lamp.yml`
- `docs/validation.md`

Expected first run: target directory, temporary download, final placement, and cleanup may change.

Expected second run: no artifact task changes. Temporary download and cleanup are skipped because the final file already has the expected checksum.

## 1. Create the artifact on the control environment

Outside the learner repository:

```bash
mkdir -p ~/course1-artifact-source
printf '%s
' 'ACFTECH Course 1 harmless training artifact' \
  > ~/course1-artifact-source/course1-training-artifact.txt
sha256sum ~/course1-artifact-source/course1-training-artifact.txt
```

Record the 64-character SHA-256 value in the ignored learner configuration and in `vars/lamp.yml` as non-secret metadata.

## 2. Identify a target-reachable control address

List candidate addresses on the control environment:

```bash
ip -brief address show scope global
```

Choose an address on the development-only network that the target can reach. Do not bind to a public interface.

Start the temporary server:

```bash
cd ~/course1-artifact-source
python3 -m http.server 8000 --bind CONTROL_REACHABLE_ADDRESS
```

From the target, test connectivity before implementing the playbook:

```bash
curl --fail --head \
  http://CONTROL_REACHABLE_ADDRESS:8000/course1-training-artifact.txt
```

When direct target-to-control connectivity is not available, use a learner-controlled development-only HTTP source that provides the exact same file. Record the source pattern without private addresses.

## 3. Implement a checksum-gated workflow

Use the Module 3 AI-development cycle. Give the assistant the expected-state contract, sanitized current files, the non-secret URL pattern, and the calculated SHA-256 value. Request a plan before code, then request a proposed diff limited to `vars/lamp.yml` and `playbooks/deploy_lamp.yml`.

The generated design must satisfy this behavioral sequence:

1. Ensure `/opt/acftech/course1` exists.
2. Use `ansible.builtin.stat` with `checksum_algorithm: sha256` on the final path.
3. Set one condition such as `lamp_artifact_needs_update` when the file is missing or its checksum differs.
4. Only when that condition is true:
   - Create `/var/tmp/acftech-course1-artifact`.
   - Download with `ansible.builtin.get_url` and `checksum: "sha256:{{ lamp_artifact_sha256 }}"`.
   - Copy the validated remote file to the final path with `remote_src: true` and mode `0644`.
   - Remove the temporary directory after successful placement.
5. Do not use `shell`, `command`, `curl`, or `wget` in the playbook.

The final-file checksum gate prevents create/download/delete tasks from changing on an identical second run.

Review the generated proposal for repeated temporary work, unsafe sources, executable permissions, non-FIPS hashes, command-based downloads, and cleanup that can run after a failed placement. Record one accepted and one rejected recommendation. Issue a meaningful corrective prompt and review the revised result before applying it.

## 4. Learner self-review gate

Before execution, verify:

- The source is learner-controlled and development-only.
- Target-to-source connectivity succeeds.
- SHA-256 is 64 hexadecimal characters.
- Destination is course-specific.
- Artifact is non-executable.
- Temporary work is conditional on the final checksum.
- Cleanup occurs only after successful placement.
- No MD5 appears in active implementation.

## 5. Validate

Run:

```bash
git diff --check
ansible-playbook --syntax-check \
  -i inventory/development.ini.example \
  playbooks/deploy_lamp.yml
ansible-playbook --check --diff \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml
ansible-playbook \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml
ansible-playbook \
  -i inventory/development.ini \
  playbooks/deploy_lamp.yml
```

Expected second run: final `stat` is `ok`; temporary create, download, copy, and cleanup tasks are skipped; no artifact task reports `changed`.

Validate the target checksum:

```bash
ansible lamp_servers -i inventory/development.ini -b \
  -m ansible.builtin.stat \
  -a 'path=/opt/acftech/course1/course1-training-artifact.txt checksum_algorithm=sha256'
```

Temporarily change one configured checksum character and confirm download validation fails without replacing the correct final artifact. Restore the checksum and rerun. Because the final file is already correct, force this negative test only in a temporary uncommitted test branch or by temporarily moving the final file aside and restoring it after the test. Record the safe test method.

## Checklist

- [ ] Exact harmless artifact content was created.
- [ ] SHA-256 was calculated locally; MD5 is absent.
- [ ] A target-reachable, development-only source was confirmed.
- [ ] Final path and mode match the contract.
- [ ] Artifact is never executed.
- [ ] Sanitized planning and bounded implementation prompts were recorded.
- [ ] An AI-generated proposal and meaningful corrective prompt were reviewed.
- [ ] One accepted and one rejected recommendation were explained.
- [ ] Temporary work is gated by the final-file checksum.
- [ ] Complete diff was self-reviewed.
- [ ] Successful cleanup was validated.
- [ ] Checksum-failure behavior was tested safely.
- [ ] No artifact task changes on the identical second run.

## Completion evidence

Record the AI-development evidence in `docs/prompt-plan.md`. Record the filename, SHA-256, source pattern without private addresses, connectivity result, expected content, first-run changes, checksum-failure result, cleanup result, and clean second-run task recap.

## Safe stopping point

Stop the temporary HTTP server after checksum validation, placement, cleanup, and clean second-run evidence are complete.

## Resume instructions

Recreate the exact artifact content if needed, compare its SHA-256 with the recorded value, restart the development-only HTTP server, test target connectivity, and confirm branch and target before resuming.

## Continue to

`08-mariadb-data-and-application-integration.md`
