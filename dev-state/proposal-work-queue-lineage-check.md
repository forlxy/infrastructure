# Proposal: Work Queue Lineage Check

Goal: Make recent queue handoff lineage mechanically checkable without adding a parser or dependency.

Class: standard

References:
- `dev-state/prd-work-queue-lineage-check.md`
- `dev-state/work-queue.md`
- `env/tests/test.sh`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-work-queue-lineage-check.md` as the single pending queue item.
2. Recent verified queue rows with `next iteration starts from` references are inspected.
3. Any referenced next PRD must appear as a PRD row in the queue.
4. Evidence records inspected queue rows and verification commands.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-work-queue-lineage-check.md`
- `dev-state/evidence-work-queue-lineage-check.md`
- `dev-state/prd-prd-evidence-pairing-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a full queue parser.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Record the starting pending row.
2. Add a lightweight queue lineage assertion to `env/tests/test.sh`.
3. Create the next PRD and queue it pending.
4. Verify with structure tests, queue scans, and hook JSON smoke.

Verification:
- `bash env/tests/test.sh`
- `rg -n "next iteration starts from|\| pending \|" dev-state/work-queue.md`
- `bash env/hooks/session-start` JSON parse smoke

Risks:
- The check is intentionally pattern-based and tied to current queue wording.

