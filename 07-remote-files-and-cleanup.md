---
title: Module 7 - Remote Files, FIPS Checksums, and Cleanup
document_type: learner_module
version: 1.1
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

Download one learner-approved non-executable training artifact, validate it with SHA-256, place it safely, and clean temporary content.

## Required input: artifact manifest

Do not select an artifact yourself. Obtain the completed artifact section of `course-config/course-inputs.example.yml` from the learner. It must provide:

- Name and purpose
- Approved source or secure acquisition path
- Version
- Filename
- SHA-256 digest
- Archive flag
- Expected contents
- Final destination
- Approval reference

Stop if the source provides only MD5 or if the digest cannot be independently verified.

## Workflow

1. Record the supplied artifact metadata in the sanitized design record.
2. Validate that the algorithm equals `sha256` and the digest is 64 hexadecimal characters.
3. Create a course-specific temporary directory outside the web root.
4. Use `ansible.builtin.get_url` with certificate validation enabled and `checksum: "sha256:..."`.
5. Use `copy` with `remote_src: true` for a normal file, or `unarchive` only when the manifest explicitly identifies an archive.
6. Never execute the downloaded content.
7. Remove temporary content after successful placement; preserve failed content only according to the documented troubleshooting plan.
8. Run twice and document any expected ephemeral temporary-directory behavior.

## Learner self-review gate

The reviewer must confirm the artifact manifest, source, digest, expected contents, destination, and cleanup behavior before target execution.

## Checklist

- [ ] Learner supplied the artifact manifest.
- [ ] Source, version, filename, and destination were reviewed.
- [ ] SHA-256 digest was supplied; MD5 is absent.
- [ ] Certificate validation remains enabled.
- [ ] Artifact is non-executable.
- [ ] Learner self-review confirmed the workflow.
- [ ] Successful cleanup was validated.
- [ ] Checksum-failure behavior was tested or documented as deferred.
- [ ] Second run has no unexplained final-state changes.

## Completion evidence

Record the artifact source, filename, SHA-256, expected content, first-run changes, cleanup result, and clean second run.

## Safe stopping point

Stop after checksum validation, placement, cleanup, and second-run evidence are complete.

## Resume instructions

Re-open the learner artifact record, confirm no metadata changed, verify the target path, then continue to Module 8.

## Continue to

`08-mariadb-data-and-application-integration.md`
