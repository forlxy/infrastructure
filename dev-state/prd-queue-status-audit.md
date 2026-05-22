# PRD: Queue Status Audit

## Goal

Audit and harden the dev-workflow queue status model so the repository can distinguish current verified work from the next pending requirement without relying on prose in evidence files.

## Context

The workflow now requires every autonomous iteration to end by writing a next requirement PRD. The next iteration should start from that PRD. The queue currently records status values in a table, but there is no focused validation that the next PRD handoff is represented as a pending queue row and that completed rows do not mask the next requirement.

## Acceptance Criteria

1. `dev-state/work-queue.md` contains exactly one pending next-iteration PRD row at the start of the iteration.
2. The pending row points to this PRD and has an evidence path reserved for the next iteration.
3. A lightweight validation command or documented manual check can detect pending/applying/verified rows in the queue.
4. Evidence for the next iteration records whether the queue status matched the handoff contract.
5. At the end of the next iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not implement a full queue parser or add dependencies.
- Do not change the existing queue table schema unless validation proves it is ambiguous.
- Do not edit unrelated PRD evidence.

## Suggested Slice

`queue-status-audit`: inspect queue status rows, add the smallest useful validation/documentation if needed, verify with deterministic commands, then create the next PRD handoff.

