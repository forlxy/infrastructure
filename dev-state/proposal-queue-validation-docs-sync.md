# Proposal: Queue Validation Docs Sync

Goal: Document the queue validation contract enforced by `env/tests/test.sh` and keep the doc tied to test assertions.

Class: standard

References:
- `dev-state/prd-queue-validation-docs-sync.md`
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. The iteration starts from `dev-state/prd-queue-validation-docs-sync.md` as the single pending queue item.
2. Queue validation rules are documented in `dev-state/queue-validation.md`.
3. The documentation covers the actual test assertions for pending rows, Markdown backticks, next-PRD lineage, and evidence-file existence.
4. Verification records structure tests and targeted doc/test consistency scans.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/proposal-queue-validation-docs-sync.md`
- `dev-state/evidence-queue-validation-docs-sync.md`
- `dev-state/prd-queue-validation-negative-proof.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a new documentation system.
- Duplicate the full test script in prose.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a compact queue validation note under `dev-state/`.
2. Add doc consistency checks to `env/tests/test.sh`.
3. Create and queue the next PRD handoff.
4. Verify with structure tests, hook JSON smoke, and targeted scans.

Verification:
- `bash env/tests/test.sh`
- `bash -n env/tests/test.sh`
- `rg -n "exactly one pending|Markdown backticks|next-PRD lineage|evidence file exists" dev-state/queue-validation.md`
- Hook JSON parse smoke.

