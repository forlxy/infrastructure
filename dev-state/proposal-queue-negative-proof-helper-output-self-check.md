# Proposal: Queue Negative Proof Helper Output Self-Check

Goal: add a focused verification command that proves `env/tests/queue-negative-proof.sh` emits the documented compact summary fields and raw-output markers.

Class: standard

References:
- `dev-state/prd-queue-negative-proof-helper-output-self-check.md`
- `env/tests/queue-negative-proof.sh`
- `dev-state/queue-validation.md`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-queue-negative-proof-helper-output-self-check.md` as the single pending queue item.
2. A focused command or script verifies that `bash env/tests/queue-negative-proof.sh` emits all five stable summary fields.
3. The focused verification checks that the raw validator output begin/end markers are emitted.
4. The focused verification remains separate from the normal `bash env/tests/test.sh` structural suite.
5. Evidence records the helper output self-check and final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/queue-negative-proof-output-check.sh`
- `dev-state/queue-validation.md`
- `dev-state/proposal-queue-negative-proof-helper-output-self-check.md`
- `dev-state/evidence-queue-negative-proof-helper-output-self-check.md`
- `dev-state/prd-queue-negative-proof-self-check-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Make the normal structural suite run the negative-proof helper.
- Change the queue table schema.
- Add external dependencies or a full test framework.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add `env/tests/queue-negative-proof-output-check.sh` as a focused Bash check.
2. Have it run `queue-negative-proof.sh`, capture output, and assert the five stable summary fields with expected values.
3. Have it assert both raw validator output markers.
4. Document the focused command in `dev-state/queue-validation.md`.
5. Verify the focused command, normal structural suite, syntax checks, and hook JSON smoke.
6. Create and queue the next PRD handoff.

Verification:
- `bash env/tests/queue-negative-proof-output-check.sh` passes.
- `bash env/tests/test.sh` passes and does not emit `queue-negative-proof: summary`.
- `bash env/tests/queue-negative-proof.sh` passes.
- `bash -n env/tests/test.sh`, `bash -n env/tests/queue-negative-proof.sh`, and `bash -n env/tests/queue-negative-proof-output-check.sh` pass.
- `bash env/hooks/session-start` output parses as JSON.

