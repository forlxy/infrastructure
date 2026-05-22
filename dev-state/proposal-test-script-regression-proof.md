# Proposal: Test Script Regression Proof

Goal: Add a focused regression proof that queue validation safely handles Markdown backticks in `dev-state/work-queue.md`.

Class: standard

References:
- `dev-state/prd-test-script-regression-proof.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-test-script-regression-proof.md` as the single pending queue item.
2. `env/tests/test.sh` includes a lightweight check proving the pending queue row contains Markdown backticks around PRD and evidence paths.
3. `bash env/tests/test.sh` passes without shell command substitution errors.
4. Evidence records inspected test-script lines and command output.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-test-script-regression-proof.md`
- `dev-state/evidence-test-script-regression-proof.md`
- `dev-state/prd-completion-audit-refresh.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a full test framework.
- Add dependencies.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Record the starting pending row.
2. Add literal-backtick assertions for the pending PRD and evidence paths.
3. Create the next PRD and queue it pending.
4. Verify with `bash env/tests/test.sh`, queue scan, hook JSON smoke, and inspected line output.

Verification:
- `bash env/tests/test.sh`
- `bash -n env/tests/test.sh`
- `rg -n "\| pending \|" dev-state/work-queue.md`
- Inspect `env/tests/test.sh` queue validation lines.

Risks:
- The proof is intentionally tied to Markdown queue formatting because that is the current workflow artifact format.

