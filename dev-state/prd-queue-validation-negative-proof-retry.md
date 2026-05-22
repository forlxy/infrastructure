# PRD: Queue Validation Negative Proof Retry

## Goal

Retry the queue-validation negative proof now that `env/tests/test.sh` fails loudly for missing queue-file overrides.

## Context

The first negative-proof iteration added `FRASTRUCTURE_QUEUE_FILE`, but later validation showed a PowerShell-created temporary path could be invisible to Bash and therefore skip queue validation. The override behavior is now documented and missing override files should fail. The next iteration should run a Bash-native temporary queue proof and update evidence with the exact failure output.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A Bash-readable temporary queue file with no pending row is tested.
3. `env/tests/test.sh` fails for that broken queue and reports the pending-count assertion.
4. The temporary queue is removed and the real queue passes.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not retain an invalid queue file.
- Do not add a full test framework.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-validation-negative-proof-retry`: run the Bash-native negative proof, record exact output, verify cleanup and real queue pass, then create the next PRD handoff.

