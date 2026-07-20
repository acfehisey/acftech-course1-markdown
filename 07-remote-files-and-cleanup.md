---
title: Module 7 - Remote Files, FIPS Checksums, and Cleanup
document_type: learner_module
version: 2.0
status: draft
owner: ACFTECH
module_number: 7
estimated_active_time: 30-40 minutes
operational_impact: development target change
training_operating_system: rhel_9
ansible_control_environment: rhel_9
fips_enabled: true
---

# Module 7 - Remote Files, FIPS Checksums, and Cleanup

## Purpose

Create a harmless non-executable training artifact, serve it from the learner's control environment, validate it with SHA-256, place it safely, and clean temporary content.

## Expected-state contract

Artifact content:

```text
ACFTECH Course 1 harmless training artifact

```

Artifact filename:

```text
course1-training-artifact.txt
```

Source: a temporary learner-controlled HTTP server on the RHEL 9 control environment.  
Final target path: `/opt/acftech/course1/course1-training-artifact.txt`.  
Checksum: learner-calculated SHA-256, exactly 64 hexadecimal characters.  
The artifact must never be executed.

Required files changed:

- `course-config/course-inputs.yml` — ignored learner record
- `vars/lamp.yml`
- `playbooks/deploy_lamp.yml`
- `docs/validation.md`

## 1. Create the artifact on the control environment

Outside the learner repository:

```bash
mkdir -p ~/course1-artifact-source
printf '%s
' 'ACFTECH Course 1 harmless training artifact'   > ~/course1-artifact-source/course1-training-artifact.txt
sha256sum ~/course1-artifact-source/course1-training-artifact.txt
```

Record the 64-character SHA-256 value in the ignored learner configuration and in `vars/lamp.yml` as non-secret metadata.

## 2. Start a temporary local HTTP server

From the source directory:

```bash
cd ~/course1-artifact-source
python3 -m http.server 8000 --bind CONTROL_ENVIRONMENT_REACHABLE_ADDRESS
```

Use an address reachable only from the development target. Keep the terminal open during the exercise. Do not expose the server publicly.

## 3. Implement the artifact workflow

1. Create `/var/tmp/acftech-course1-artifact`.
2. Use `ansible.builtin.get_url` with certificate validation left at its default and `checksum: "sha256:{{ lamp_artifact_sha256 }}"`.
3. Copy the validated remote file to `/opt/acftech/course1/course1-training-artifact.txt` with `remote_src: true`.
4. Set a non-executable mode such as `0644`.
5. Remove the temporary directory after successful placement.
6. Do not use `shell`, `command`, `curl`, or `wget`.

## 4. Learner self-review gate

Before execution, verify:

- Source is learner-controlled and development-only
- SHA-256 is 64 hexadecimal characters
- Destination is course-specific
- Artifact is non-executable
- Temporary cleanup occurs only after successful placement
- No MD5 appears in active implementation

## 5. Validate

Run syntax, check mode, first execution, and an identical second execution. Then temporarily change one checksum character and confirm download validation fails without replacing the final artifact. Restore the correct checksum and rerun.

Expected first run: temporary download, final placement, and cleanup may change.  
Expected second run: no unexplained final-state changes. Temporary workflow behavior must be documented if it produces an expected transient change.

## Checklist

- [ ] Exact harmless artifact content was created.
- [ ] SHA-256 was calculated locally; MD5 is absent.
- [ ] Source server is learner-controlled and development-only.
- [ ] Final path and mode match the contract.
- [ ] Artifact is never executed.
- [ ] Complete diff was self-reviewed.
- [ ] Successful cleanup was validated.
- [ ] Checksum-failure behavior was tested.
- [ ] Second run has no unexplained final-state changes.

## Completion evidence

Record the filename, SHA-256, source pattern without private addresses, expected content, first-run changes, checksum-failure result, cleanup result, and second-run result.

## Safe stopping point

Stop the temporary HTTP server after checksum validation, placement, cleanup, and second-run evidence are complete.

## Resume instructions

Recreate the exact artifact content if needed, recalculate and compare the SHA-256 value, restart the local HTTP server, and confirm the branch and target before resuming.

## Continue to

`08-mariadb-data-and-application-integration.md`
