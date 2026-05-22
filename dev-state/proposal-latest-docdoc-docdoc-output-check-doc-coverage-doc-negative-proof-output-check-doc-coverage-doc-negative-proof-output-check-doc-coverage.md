# Proposal: Latest DocDoc Coverage Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage Documentation Negative Proof Output Check Documentation Coverage

## Slice

`latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage`

## Classification

Standard documentation/test-sync slice. It documents the newest focused output checker and adds normal-suite structural assertions without invoking focused mutation helpers from `env/tests/test.sh`.

## Plan

1. Add a `dev-state/queue-validation.md` section for `env/tests/test-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check.sh`.
2. Document the three stable helper output fields and the checker final PASS line.
3. Add matching `env/tests/test.sh` assertions for the checker command, fields, and PASS line.
4. Verify the focused checker remains opt-in and still passes.
5. Verify syntax, normal suite, queue negative proof, and exactly one pending handoff.
6. Queue a next PRD for worktree/subagent state management, because the active objective now requires main-branch worktree state tracking and cleanup support.

## Owned Files

- `dev-state/queue-validation.md`
- `env/tests/test.sh`
- `dev-state/proposal-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage.md`
- `dev-state/evidence-latest-docdoc-docdoc-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage-doc-negative-proof-output-check-doc-coverage.md`
- `dev-state/prd-worktree-subagent-state-management.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

## Acceptance Mapping

PRD criterion | Proposal coverage
--- | ---
Start from this PRD as the single pending queue item | Current pending row is selected for this iteration.
Proposal describes docs and opt-in boundary | This proposal names the doc and test changes and keeps focused scripts separate.
Document focused checker command | Planned queue-validation section names the exact checker path.
Document stable output fields | Planned docs include all three exact `_doc_` fields.
Document checker PASS line | Planned docs include the exact final PASS line.
`env/tests/test.sh` asserts docs | Planned structural assertions match the documented command, fields, and PASS line.
Verification records required commands | Evidence will record syntax, focused checker, normal suite, queue negative proof, and handoff checks.
Next PRD queued | Queue update will add exactly one following pending row for worktree/subagent state management.

## Worktree Note

`git worktree list --porcelain` shows the main worktree on unborn `master` with `HEAD 0000000000000000000000000000000000000000`, and `git rev-parse --verify HEAD` fails. This slice stays on the main worktree and records the next PRD to add resumable worktree/subagent state management before parallel lanes are used.
