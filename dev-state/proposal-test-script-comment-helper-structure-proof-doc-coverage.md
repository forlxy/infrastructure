# Proposal: Test Script Comment Helper Structure Proof Doc Coverage

Goal: document the helper-structure proof script and output checker, then make the normal suite assert those documentation terms stay present.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-coverage.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-doc-coverage.md` as the single pending queue item.
2. `dev-state/queue-validation.md` documents `test-script-comment-helper-structure-proof.sh`.
3. The documentation mentions `definition_exit_status`, `usage_exit_status`, and `restored_match`.
4. The documentation mentions `test-script-comment-helper-structure-proof-output-check.sh`.
5. `env/tests/test.sh` asserts the documentation includes those helper/output-check terms.
6. Evidence records syntax checks, the focused output checker, and a final passing real-queue test.
7. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-doc-coverage.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-doc-coverage.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-doc-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Change helper behavior.
- Add a shell linter dependency.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a short documentation section for the helper-structure proof and output checker to `dev-state/queue-validation.md`.
2. Add normal-suite assertions for the script name, summary fields, and output-check script name.
3. Run syntax checks, focused helper output checker, normal suite, queue output checker, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes against the real queue.
- Existing queue negative-proof checks and hook JSON smoke still pass.

