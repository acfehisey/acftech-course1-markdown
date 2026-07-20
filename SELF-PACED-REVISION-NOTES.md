# Self-Paced Revision Notes - Revision 4

This revision applies the independent-student audit for reviewed revision `6c740e1`.

## Linear-flow corrections

- The ignored learner configuration now lives consistently in the learner lab repository at `course-config/course-inputs.yml`.
- The starter repository includes the configuration example and `.gitignore` excludes the working copy.
- Module 1 no longer resumes into a repository that has not been created.
- Modules 3 and 4 explicitly populate and refine the supplied skeleton rather than recreating it.
- Windows learners complete Appendix C before Module 2.
- Module 13 supports both Module 12 local-only and remote-publication paths.

## Self-paced content corrections

- Remaining instructor, handoff, named-reviewer, and organization-decision language was removed from core implementation modules.
- Module 7 is now a fully self-contained harmless artifact exercise using a learner-created text file, local HTTP server, and learner-calculated SHA-256.
- Module 8 follows the correct order: dependency selection, planning, plan self-review, implementation, diff review, target confirmation, execution, idempotence, and drift.
- `python3-PyMySQL` is introduced in Module 8 rather than the Module 5 package baseline.

## Independent validation improvements

- Modules 5–8 now contain expected-state contracts with required files, variables, paths or data identifiers, first-run expectations, second-run expectations, and validation commands.
- Course safety rules are distinguished from organization-specific policy.
- Editorial issues in Appendices A–C were corrected.

## Revision 5

- Resolved the rerun audit blockers and instructional deficits.
- Added `tools/verify-course-package.sh` and `END-TO-END-REVIEW.md`.
- Added checksum-gated artifact handling, explicit SELinux validation, objective assessment scoring, optional code-assistant/manual paths, and collection compatibility verification.
- Corrected additional end-to-end consistency issues in inventory group names, starter terminology, Module 9 expected state, and MariaDB namespace guidance.
