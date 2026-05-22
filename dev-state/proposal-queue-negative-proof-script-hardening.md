# Proposal: Queue Negative Proof Script Hardening

Goal: make the queue-validation negative proof repeatable from a simple repo-local command that does not depend on fragile PowerShell-to-Bash inline quoting.

Class: standard

References:
- `dev-state/prd-queue-negative-proof-script-hardening.md`
- `env/tests/test.sh`
- `dev-state/queue-validation.md`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-queue-negative-proof-script-hardening.md` as the single pending queue item.
2. A reliable negative-proof invocation is documented or implemented without external dependencies.
3. The invocation avoids persistent invalid queue state.
4. Evidence records the negative proof and final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/queue-negative-proof.sh`
- `dev-state/queue-validation.md`
- `dev-state/proposal-queue-negative-proof-script-hardening.md`
- `dev-state/evidence-queue-negative-proof-script-hardening.md`
- `dev-state/prd-queue-negative-proof-output-contract.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a full test framework.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add `env/tests/queue-negative-proof.sh` as a tiny Bash helper that copies the real queue to a temporary file, changes pending status to `done` in the copy only, runs `env/tests/test.sh` with `FRASTRUCTURE_QUEUE_FILE` pointing at the copy, and requires the expected failure.
2. Document the helper in `dev-state/queue-validation.md`.
3. Verify the helper reports the expected negative proof and leaves the real queue valid.
4. Run the full positive test, Bash syntax checks, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- `bash env/tests/queue-negative-proof.sh` exits 0 and reports the expected pending-count failure.
- `bash env/tests/test.sh` passes against the real queue after the negative proof.
- `bash -n env/tests/test.sh` passes.
- `bash -n env/tests/queue-negative-proof.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.
