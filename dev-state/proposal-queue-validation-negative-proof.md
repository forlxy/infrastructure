# Proposal: Queue Validation Negative Proof

Goal: Prove queue validation fails for a broken handoff queue without leaving invalid repository state.

Class: standard

References:
- `dev-state/prd-queue-validation-negative-proof.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`
- `dev-state/queue-validation.md`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-queue-validation-negative-proof.md` as the single pending queue item.
2. A temporary broken queue condition is tested without modifying persistent queue state.
3. `env/tests/test.sh` fails for the selected broken condition.
4. Evidence records failing command output, cleanup, and final passing command.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-queue-validation-negative-proof.md`
- `dev-state/evidence-queue-validation-negative-proof.md`
- `dev-state/prd-queue-validation-override-docs.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Commit or retain invalid queue state.
- Add a full test framework.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a `FRASTRUCTURE_QUEUE_FILE` override to `env/tests/test.sh`.
2. Use a temp copy of the queue with the pending row changed to verified to prove the one-pending assertion fails.
3. Run the real test suite again against the repository queue.
4. Create the next PRD and queue it pending.

Verification:
- Negative proof command using temp queue override exits nonzero and reports the pending-count failure.
- `bash env/tests/test.sh` passes against the real queue.
- `bash -n env/tests/test.sh`
- Hook JSON smoke.

Risks:
- The override is a test affordance; it should remain scoped to queue validation and not change default behavior.

