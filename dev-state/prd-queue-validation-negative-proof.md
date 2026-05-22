# PRD: Queue Validation Negative Proof

## Goal

Add a documented negative proof for queue validation so future maintainers can see that the lightweight checks fail when the handoff contract is broken.

## Context

The queue validation contract is now documented and enforced by `env/tests/test.sh`. The next iteration should prove the validation is not only a positive smoke check by temporarily exercising a broken queue condition and recording the failure without leaving the repository broken.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A temporary or simulated broken queue condition is tested without leaving persistent invalid state.
3. The proof demonstrates that `env/tests/test.sh` fails for the selected broken condition.
4. Evidence records the failing command output, cleanup, and final passing command.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not commit or retain an invalid queue state.
- Do not add a full test framework.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-validation-negative-proof`: run a bounded negative proof against the queue validation, restore valid state, verify, record evidence, and create the next PRD handoff.

