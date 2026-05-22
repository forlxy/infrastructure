# Proposal: Queue Negative Proof Self-Check Doc Coverage

Goal: extend `env/tests/test.sh` so the normal structural suite catches drift if `dev-state/queue-validation.md` stops documenting the focused helper output self-check command.

Class: standard

References:
- `dev-state/prd-queue-negative-proof-self-check-doc-coverage.md`
- `env/tests/test.sh`
- `dev-state/queue-validation.md`
- `env/tests/queue-negative-proof-output-check.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-queue-negative-proof-self-check-doc-coverage.md` as the single pending queue item.
2. `env/tests/test.sh` validates that `dev-state/queue-validation.md` documents `env/tests/queue-negative-proof-output-check.sh`.
3. `env/tests/test.sh` validates that the docs state the focused output check remains separate from the normal structural suite.
4. The added checks do not run either negative-proof helper script as part of the normal structural suite.
5. Evidence records the updated structural checks and final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-queue-negative-proof-self-check-doc-coverage.md`
- `dev-state/evidence-queue-negative-proof-self-check-doc-coverage.md`
- `dev-state/prd-queue-validation-docs-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Make the normal structural suite run the negative-proof helper or output-check helper.
- Change the queue table schema.
- Add external dependencies or a full test framework.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add queue-validation doc assertions in `env/tests/test.sh` for `queue-negative-proof-output-check.sh`.
2. Add an assertion that the docs describe the focused check as separate from `bash env/tests/test.sh`.
3. Verify the normal suite output does not include helper runtime markers.
4. Run focused helper checks separately for evidence.
5. Create and queue the next PRD handoff.

Verification:
- `bash env/tests/test.sh` passes against the real queue.
- Normal suite output includes the new doc assertions and does not include `queue-negative-proof: summary` or `queue-negative-proof-output-check: PASS`.
- `bash env/tests/queue-negative-proof.sh` passes.
- `bash env/tests/queue-negative-proof-output-check.sh` passes.
- Syntax checks pass for all touched shell scripts.
- `bash env/hooks/session-start` output parses as JSON.

