# Proposal: Queue Validation Negative Proof Retry

Goal: Re-run the queue validation negative proof with reliable shell handling and record exact failure evidence.

Class: standard

References:
- `dev-state/prd-queue-validation-negative-proof-retry.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`
- `dev-state/evidence-queue-validation-negative-proof.md`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-queue-validation-negative-proof-retry.md` as the single pending queue item.
2. A Bash-readable temporary queue with no pending row is tested.
3. `env/tests/test.sh` fails for that broken queue and reports the pending-count assertion.
4. The temporary/broken queue state is removed or restored, and the real queue passes.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/proposal-queue-validation-negative-proof-retry.md`
- `dev-state/evidence-queue-validation-negative-proof-retry.md`
- `dev-state/prd-queue-negative-proof-script-hardening.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Retain an invalid queue file.
- Add a full test framework.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Record the starting pending row.
2. Run a Bash-readable temporary queue proof and capture the pending-count failure.
3. Run a repository-queue backup/restore proof to verify no invalid queue state is retained.
4. Verify the real queue with `bash env/tests/test.sh`.
5. Create and queue the next PRD handoff.

Verification:
- Negative proof output includes `before:1`, `after:0`, `exit:1`, and the pending-count failure.
- Real queue `bash env/tests/test.sh` passes.
- `bash -n env/tests/test.sh` passes.
- Hook JSON parse smoke passes.

