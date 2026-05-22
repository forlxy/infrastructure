# PRD: Work Queue Lineage Check

## Goal

Check that each recent verified queue row points to the next PRD named in its fallback/next-slice column, so the persistent loop has a readable lineage from one iteration to the next.

## Context

The workflow now requires every iteration to leave a next PRD. The queue records this in prose in the fallback/next-slice column. The next iteration should verify that recent rows form a coherent chain and fix the smallest inconsistency if one exists.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Recent verified queue rows are inspected for a readable next-PRD lineage.
3. Any broken or stale next-PRD reference discovered in the inspected scope is corrected.
4. Evidence records the inspected queue rows and verification commands.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a full queue parser.
- Do not change the queue table schema unless lineage cannot be represented clearly.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`work-queue-lineage-check`: inspect recent queue handoff rows, fix one concrete lineage inconsistency if found, verify, record evidence, and create the next PRD handoff.

