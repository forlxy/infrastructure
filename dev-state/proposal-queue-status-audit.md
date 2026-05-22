# Proposal: Queue Status Audit

Goal: Make the dev-workflow handoff queue status mechanically checkable with a lightweight test.

Class: standard

References:
- `dev-state/prd-queue-status-audit.md`
- `dev-state/work-queue.md`
- `env/tests/test.sh`
- `dev-state/evidence-queue-status-audit.md`

Acceptance criteria:
1. The iteration starts from exactly one pending queue row, pointing to `dev-state/prd-queue-status-audit.md`.
2. The pending row has an evidence path reserved for this iteration.
3. `env/tests/test.sh` validates that `dev-state/work-queue.md` has exactly one pending next-requirement row when the queue file exists.
4. Evidence records the starting queue status and final verification.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-queue-status-audit.md`
- `dev-state/evidence-queue-status-audit.md`
- `dev-state/prd-evidence-command-log-consistency.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a full Markdown table parser.
- Add dependencies.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a small queue-status validation block to `env/tests/test.sh`.
2. Verify the existing handoff row is detected.
3. Mark this slice verified and create the next PRD.
4. Queue the next PRD as the single pending row.
5. Run structure tests and targeted queue scans.

Verification:
- `bash env/tests/test.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- Targeted scans for current and next PRD paths.

Risks:
- The validation is intentionally simple and depends on the current queue table columns.

