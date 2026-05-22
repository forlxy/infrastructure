# PRD: Queue Negative Proof Self-Check Doc Coverage

## Goal

Extend structural validation so `env/tests/test.sh` catches drift if `dev-state/queue-validation.md` stops documenting the focused helper output self-check command.

## Context

`queue-negative-proof-helper-output-self-check` added `env/tests/queue-negative-proof-output-check.sh`, a focused runtime check for the negative-proof helper output contract. The command is documented in `dev-state/queue-validation.md`, but the normal structural suite does not yet assert that this focused command remains documented.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `env/tests/test.sh` validates that `dev-state/queue-validation.md` documents `env/tests/queue-negative-proof-output-check.sh`.
3. `env/tests/test.sh` validates that the docs state the focused output check remains separate from the normal structural suite.
4. The added checks do not run either negative-proof helper script as part of the normal structural suite.
5. Evidence records the updated structural checks and final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not make the normal structural suite run the negative-proof helper or output-check helper.
- Do not change the queue table schema.
- Do not add external dependencies or a full test framework.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-negative-proof-self-check-doc-coverage`: add structural doc assertions for the focused output-check command, verify the suite, record evidence, and create the next PRD handoff.

