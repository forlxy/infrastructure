# PRD: Queue Negative Proof Doc Test Coverage

## Goal

Extend structural validation so `env/tests/test.sh` catches drift between `dev-state/queue-validation.md` and the queue negative-proof helper output contract.

## Context

`queue-negative-proof-output-contract` added stable summary fields and raw-output markers to `env/tests/queue-negative-proof.sh`, then documented them in `dev-state/queue-validation.md`. The normal structural suite already checks several queue-validation doc claims, but it does not yet assert that the helper summary fields or raw-output markers stay documented.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `env/tests/test.sh` validates that `dev-state/queue-validation.md` documents the helper's stable summary fields.
3. `env/tests/test.sh` validates that `dev-state/queue-validation.md` documents the raw validator output markers.
4. The added checks do not run the negative-proof helper as part of the normal structural suite.
5. Evidence records the updated structural checks and a final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not make the normal structural suite intentionally fail as a negative proof.
- Do not change the queue table schema.
- Do not add external dependencies or a full test framework.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-negative-proof-doc-test-coverage`: add doc-contract assertions to `env/tests/test.sh`, verify the suite, record evidence, and create the next PRD handoff.

