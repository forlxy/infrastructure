# PRD: Evidence Command Log Consistency

## Goal

Make evidence files consistently record the verification commands that prove each completed slice, including queue-status and handoff checks.

## Context

The persistent-loop workflow now depends on evidence files to prove that each iteration completed and handed off a next PRD. Existing evidence files are mostly complete, but there is no focused pass that checks command-log consistency across the latest workflow evidence files.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Evidence files for recent workflow slices are inspected for command logs and verification claims.
3. Any missing or stale command-log entry discovered in the inspected scope is corrected.
4. A deterministic command or documented manual check records which evidence files were inspected.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not rewrite old evidence files unless a concrete inconsistency is found.
- Do not add dependencies or a full evidence parser.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`evidence-command-log-consistency`: inspect recent evidence command logs, fix the smallest concrete inconsistency found, verify, record evidence, and create the next PRD handoff.

