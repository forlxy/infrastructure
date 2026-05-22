# Proposal: Completion Audit Refresh

Goal: Refresh `dev-state/completion-audit.md` so it matches the current persistent-loop state.

Class: standard

References:
- `dev-state/prd-completion-audit-refresh.md`
- `dev-state/completion-audit.md`
- `dev-state/work-queue.md`
- `env/tests/test.sh`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-completion-audit-refresh.md` as the single pending queue item.
2. `completion-audit.md` lists the latest verified slices and current pending next PRD.
3. The audit distinguishes intentional pending handoff work from blocked or incomplete current work.
4. Verification commands are recorded for structure tests, queue pending count, and hook JSON smoke.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/completion-audit.md`
- `dev-state/proposal-completion-audit-refresh.md`
- `dev-state/evidence-completion-audit-refresh.md`
- `dev-state/prd-work-queue-lineage-check.md`
- `dev-state/work-queue.md`

Non-goals:
- Mark the persistent-loop goal complete.
- Rewrite unrelated historical evidence files.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Record the starting pending row.
2. Replace stale audit summary with current loop status.
3. Add next PRD handoff.
4. Mark this slice verified and queue the next PRD.
5. Run structure tests, hook JSON smoke, queue scans, and audit checks.

Verification:
- `bash env/tests/test.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- `bash env/hooks/session-start` JSON parse smoke
- `rg` checks for current verified and pending slice names in `completion-audit.md`

