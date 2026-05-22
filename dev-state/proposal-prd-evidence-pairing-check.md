# Proposal: PRD Evidence Pairing Check

Goal: Make verified queue rows prove that their evidence files exist on disk.

Class: standard

References:
- `dev-state/prd-prd-evidence-pairing-check.md`
- `dev-state/work-queue.md`
- `env/tests/test.sh`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-prd-evidence-pairing-check.md` as the single pending queue item.
2. Recent verified queue rows are inspected for evidence paths.
3. Missing evidence files are detected by lightweight validation.
4. Evidence records inspected queue rows and verification commands.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-prd-evidence-pairing-check.md`
- `dev-state/evidence-prd-evidence-pairing-check.md`
- `dev-state/prd-queue-validation-docs-sync.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a full queue parser.
- Rewrite old evidence content without a missing or wrong evidence path.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a shell validation block that extracts evidence paths from verified queue rows.
2. Fail if a verified row lacks an evidence path or points to a missing file.
3. Create the next PRD and queue it pending.
4. Verify with structure tests, queue scans, hook JSON smoke, and evidence path scans.

Verification:
- `bash env/tests/test.sh`
- `bash -n env/tests/test.sh`
- `rg -n "\| pending \||evidence-prd-evidence-pairing-check|queue-validation-docs-sync" dev-state/work-queue.md dev-state/completion-audit.md`
- Hook JSON parse smoke.

Risks:
- The validation is tied to the current Markdown queue table and evidence path convention.

