# PRD: Queue Validation Override Docs

## Goal

Document the `FRASTRUCTURE_QUEUE_FILE` test override added for queue-validation negative proofs so it is clear that the override is a test affordance, not the default workflow path.

## Context

`env/tests/test.sh` now supports `FRASTRUCTURE_QUEUE_FILE` so negative proofs can run against temporary queue files without corrupting `dev-state/work-queue.md`. The next iteration should document that behavior and verify the documentation matches the script.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `dev-state/queue-validation.md` documents `FRASTRUCTURE_QUEUE_FILE`.
3. The documentation states the default queue remains `dev-state/work-queue.md`.
4. Verification records structure tests and a targeted doc/script consistency scan.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add another override.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-validation-override-docs`: document the queue-file override, verify doc/script consistency, record evidence, and create the next PRD handoff.

