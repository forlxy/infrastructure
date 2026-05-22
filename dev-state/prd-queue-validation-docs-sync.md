# PRD: Queue Validation Docs Sync

## Goal

Document the queue validation rules now enforced by `env/tests/test.sh` so future workflow edits can understand the pending, lineage, and evidence-file checks without reverse-engineering the shell script.

## Context

The test suite now validates the persistent-loop queue contract: exactly one pending next PRD, pending row PRD/evidence formatting, verified-row next-PRD lineage, and verified-row evidence file existence. The next iteration should synchronize this behavior into a concise documentation artifact.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. Queue validation rules are documented in a compact repo-local workflow note or existing audit/reference file.
3. The documentation matches the actual assertions in `env/tests/test.sh`.
4. Verification records structure tests and a targeted doc/test consistency scan.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a new documentation system.
- Do not duplicate the full test script in prose.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`queue-validation-docs-sync`: document the queue validation contract, verify docs match the test assertions, record evidence, and create the next PRD handoff.

