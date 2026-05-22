# PRD: Queue Negative Proof Helper Output Self-Check

## Goal

Add a focused verification path that checks `env/tests/queue-negative-proof.sh` actually emits the documented compact summary fields and raw-output markers.

## Context

`queue-negative-proof-doc-test-coverage` made `env/tests/test.sh` assert that `dev-state/queue-validation.md` documents the negative-proof helper output contract. That protects docs from drifting, but the normal structural suite intentionally does not run the helper. A focused self-check can verify the helper's runtime output contract without making the normal suite run an expected-failure proof.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A focused command or script verifies that `bash env/tests/queue-negative-proof.sh` emits all five stable summary fields.
3. The focused verification checks that the raw validator output begin/end markers are emitted.
4. The focused verification remains separate from the normal `bash env/tests/test.sh` structural suite.
5. Evidence records the helper output self-check and final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not make the normal structural suite run the negative-proof helper.
- Do not change the queue table schema.
- Do not add external dependencies or a full test framework.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-negative-proof-helper-output-self-check`: add focused helper-output verification, verify it, record evidence, and create the next PRD handoff.

