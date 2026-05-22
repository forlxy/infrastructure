# Proposal: Queue Negative Proof Doc Test Coverage

Goal: extend `env/tests/test.sh` so the normal structural suite catches drift between `dev-state/queue-validation.md` and the negative-proof helper output contract.

Class: standard

References:
- `dev-state/prd-queue-negative-proof-doc-test-coverage.md`
- `env/tests/test.sh`
- `dev-state/queue-validation.md`
- `env/tests/queue-negative-proof.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-queue-negative-proof-doc-test-coverage.md` as the single pending queue item.
2. `env/tests/test.sh` validates that `dev-state/queue-validation.md` documents the helper's stable summary fields.
3. `env/tests/test.sh` validates that `dev-state/queue-validation.md` documents the raw validator output markers.
4. The added checks do not run the negative-proof helper as part of the normal structural suite.
5. Evidence records the updated structural checks and a final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-queue-negative-proof-doc-test-coverage.md`
- `dev-state/evidence-queue-negative-proof-doc-test-coverage.md`
- `dev-state/prd-queue-negative-proof-helper-output-self-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Make the normal structural suite intentionally fail as a negative proof.
- Change the queue table schema.
- Add external dependencies or a full test framework.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add doc-contract assertions to the existing queue-validation doc block in `env/tests/test.sh`.
2. Assert all five stable helper summary fields are documented.
3. Assert both raw-output marker strings are documented.
4. Verify the normal suite passes and its output does not include helper runtime summary lines.
5. Run the focused helper separately as evidence, not as part of the normal suite.
6. Create and queue the next PRD handoff.

Verification:
- `bash env/tests/test.sh` passes against the real queue.
- Normal suite output includes the new queue-validation doc assertions and does not include `queue-negative-proof: summary`.
- `bash env/tests/queue-negative-proof.sh` passes as a separate focused proof.
- `bash -n env/tests/test.sh` passes.
- `bash -n env/tests/queue-negative-proof.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.

