# PRD: PRD Evidence Pairing Check

## Goal

Check that every recent verified queue row points to an evidence file that exists, so verified work is backed by a concrete proof artifact.

## Context

The persistent loop now validates that queue handoff rows point to existing next PRDs. The next useful workflow-quality check is to verify that completed queue rows also have evidence artifacts present on disk.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Recent verified queue rows are inspected for evidence paths.
3. Any missing evidence file discovered in the inspected scope is created or the queue row is corrected.
4. Evidence records the inspected queue rows and verification commands.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a full queue parser.
- Do not rewrite old evidence content unless the queue points to a missing or wrong file.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`prd-evidence-pairing-check`: inspect verified queue evidence paths, fix one concrete missing/wrong pairing if found, verify, record evidence, and create the next PRD handoff.

