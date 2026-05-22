# Proposal: Queue Validation Override Docs

Goal: Document the `FRASTRUCTURE_QUEUE_FILE` override and make missing override files fail loudly.

Class: standard

References:
- `dev-state/prd-queue-validation-override-docs.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-queue-validation-override-docs.md` as the single pending queue item.
2. `dev-state/queue-validation.md` documents `FRASTRUCTURE_QUEUE_FILE`.
3. The documentation states the default queue remains `dev-state/work-queue.md`.
4. Verification records structure tests and targeted doc/script consistency scans.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/proposal-queue-validation-override-docs.md`
- `dev-state/evidence-queue-validation-override-docs.md`
- `dev-state/prd-queue-validation-missing-override-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add another override.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Document the override and default queue behavior.
2. Add doc consistency checks for the override.
3. Make missing queue-file overrides fail instead of skipping validation.
4. Create the next PRD and queue it pending.
5. Verify with structure tests, syntax check, hook JSON smoke, and targeted scans.

Verification:
- `bash env/tests/test.sh`
- `bash -n env/tests/test.sh`
- `rg -n "FRASTRUCTURE_QUEUE_FILE|dev-state/work-queue.md|missing queue file" env/tests/test.sh dev-state/queue-validation.md`
- Hook JSON parse smoke.

