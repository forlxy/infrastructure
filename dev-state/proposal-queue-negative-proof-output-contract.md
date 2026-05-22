# Proposal: Queue Negative Proof Output Contract

Goal: make `env/tests/queue-negative-proof.sh` emit compact, stable proof fields while still exposing the raw validator failure output for diagnosis.

Class: standard

References:
- `dev-state/prd-queue-negative-proof-output-contract.md`
- `env/tests/queue-negative-proof.sh`
- `dev-state/queue-validation.md`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-queue-negative-proof-output-contract.md` as the single pending queue item.
2. The helper emits or documents stable summary fields for source pending count, broken-copy pending count, validator exit status, expected failure match, and real-queue pending count.
3. The helper still exposes enough failure output to diagnose unexpected validator behavior.
4. The real queue remains unmodified by the proof.
5. Evidence records the compact proof summary and final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/queue-negative-proof.sh`
- `dev-state/queue-validation.md`
- `dev-state/proposal-queue-negative-proof-output-contract.md`
- `dev-state/evidence-queue-negative-proof-output-contract.md`
- `dev-state/prd-queue-negative-proof-doc-test-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Hide unexpected validator failures behind a false PASS.
- Change the queue table schema.
- Add external dependencies or a full test framework.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Update `env/tests/queue-negative-proof.sh` to print stable `key=value` summary fields:
   - `source_pending_count`
   - `broken_copy_pending_count`
   - `validator_exit_status`
   - `expected_failure_match`
   - `real_queue_pending_count`
2. Wrap raw validator output in explicit begin/end markers so failures remain diagnosable.
3. Keep the PASS condition strict: non-zero validator exit, expected failure match, and unchanged real queue pending count.
4. Document the summary contract in `dev-state/queue-validation.md`.
5. Verify the helper output, normal queue validation, syntax checks, and hook JSON smoke.
6. Create and queue the next PRD handoff.

Verification:
- `bash env/tests/queue-negative-proof.sh` emits all stable fields and exits 0.
- Helper output includes raw validator output markers.
- `bash env/tests/test.sh` passes against the real queue after the negative proof.
- `bash -n env/tests/test.sh` passes.
- `bash -n env/tests/queue-negative-proof.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.

