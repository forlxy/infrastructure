# Proposal: Evidence Command Log Consistency

Goal: Correct stale command-log evidence in recent workflow evidence and preserve the persistent-loop handoff.

Class: standard

References:
- `dev-state/prd-evidence-command-log-consistency.md`
- `dev-state/evidence-queue-status-audit.md`
- `dev-state/work-queue.md`
- `env/tests/test.sh`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-evidence-command-log-consistency.md` as the single pending queue item.
2. Recent evidence files are inspected for command logs and stale verification claims.
3. The stale `queue-status-audit` command log is corrected to record the failed test and subsequent fix.
4. A deterministic command records the inspected evidence scope.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/proposal-evidence-command-log-consistency.md`
- `dev-state/evidence-evidence-command-log-consistency.md`
- `dev-state/evidence-queue-status-audit.md`
- `dev-state/prd-test-script-regression-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Rewrite old evidence files without a concrete inconsistency.
- Add dependencies or a full evidence parser.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Record the starting pending row for this PRD.
2. Inspect recent evidence command logs with a deterministic `rg` command.
3. Correct `evidence-queue-status-audit.md` to include the actual failed test and fix.
4. Create the next PRD and queue it as the only pending row.
5. Verify tests, queue state, hook JSON, and evidence scan.

Verification:
- `bash env/tests/test.sh`
- `rg -n "Commands run:|PASS after final|FAIL|failed|失败|IO error|rg: dev-state/evidence-\*" dev-state -g 'evidence-*.md'`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- Hook JSON parse smoke.

Risks:
- This is a targeted consistency pass over recent workflow evidence, not an exhaustive audit of every historical sentence.

