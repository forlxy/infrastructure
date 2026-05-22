# Evidence: Queue Negative Proof Output Contract

Slice: queue-negative-proof-output-contract

Class: standard

Status: verified

Changed files:
- `env/tests/queue-negative-proof.sh`
- `dev-state/queue-validation.md`
- `dev-state/proposal-queue-negative-proof-output-contract.md`
- `dev-state/evidence-queue-negative-proof-output-contract.md`
- `dev-state/prd-queue-negative-proof-doc-test-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Commands run:
- Starting queue read: single pending row pointed to `dev-state/prd-queue-negative-proof-output-contract.md`.
- `bash -n env/tests/test.sh`: PASS.
- `bash -n env/tests/queue-negative-proof.sh`: PASS.
- `bash env/tests/queue-negative-proof.sh`: PASS. Compact summary included:
  - `source_pending_count=1`
  - `broken_copy_pending_count=0`
  - `validator_exit_status=1`
  - `expected_failure_match=true`
  - `real_queue_pending_count=1`
- `bash env/tests/queue-negative-proof.sh`: raw validator output appeared between `queue-negative-proof: validator-output-begin` and `queue-negative-proof: validator-output-end`, including the expected pending-count failure.
- `bash env/tests/test.sh`: PASS, 55 checks.
- `bash env/hooks/session-start` redirected to a temp file and parsed with PowerShell `ConvertFrom-Json`: PASS, `json-ok`.

Manual checks:
- This iteration started from the single pending handoff row for `dev-state/prd-queue-negative-proof-output-contract.md`.
- The helper now emits stable summary fields before raw validator output.
- The helper still exits successfully only after a non-zero validator exit, expected pending-count failure match, and unchanged real queue pending count.
- `dev-state/prd-queue-negative-proof-doc-test-coverage.md` was created as the next requirement and intentionally left pending for the following iteration.

Subagent or self-review:
- Self-review checked that the helper does not hide unexpected validator failures: it records the validator exit status, records whether the expected failure matched, prints raw output, and still exits non-zero if the validator unexpectedly passes or the expected failure is missing.
- No subagent was used because the user did not explicitly request subagents in this turn.

Traceability table:

PRD criterion or non-goal | Behavior or contract changed | Changed files | Verification or manual proof | Doc update or non-update reason | Residual risk
--- | --- | --- | --- | --- | ---
1. Started from this PRD | Queue had one pending row for `prd-queue-negative-proof-output-contract.md` at iteration start | `dev-state/work-queue.md` | Starting queue read | Evidence records starting state | None
2. Stable summary fields | Helper prints source count, broken-copy count, validator exit, expected match, and real queue count | `env/tests/queue-negative-proof.sh`, `dev-state/queue-validation.md` | Helper output included all five fields with expected values | Queue validation docs list the fields | The docs are not yet covered by structural tests
3. Failure output remains diagnosable | Raw validator output is printed between explicit markers | `env/tests/queue-negative-proof.sh`, `dev-state/queue-validation.md` | Helper output included begin/end markers and full failing validator output | Docs describe the markers | None
4. Real queue unmodified | Helper only mutates temp copy and verifies real queue count | `env/tests/queue-negative-proof.sh` | `real_queue_pending_count=1`; real `bash env/tests/test.sh` passed | Existing docs explain temp-copy behavior | None
5. Evidence records compact proof and positive test | Evidence includes summary fields and real queue PASS | `dev-state/evidence-queue-negative-proof-output-contract.md` | Evidence commands list helper summary and `bash env/tests/test.sh` PASS, 55 checks | Required by PRD | None
6. New next PRD queued | Created `prd-queue-negative-proof-doc-test-coverage.md` and queued it pending | `dev-state/prd-queue-negative-proof-doc-test-coverage.md`, `dev-state/work-queue.md` | Final queue validation pending row points to next PRD | Satisfies persistent-loop handoff rule | Next PRD remains intentionally pending
Non-goal: do not hide unexpected failures | Helper prints exit/match fields and fails strict conditions | `env/tests/queue-negative-proof.sh` | Self-review and helper PASS path | Matches PRD non-goal | None
Non-goal: no schema change | Queue table columns unchanged | `dev-state/work-queue.md` | Real queue test PASS | Matches PRD non-goal | None
Non-goal: no dependencies/framework | Added no dependency or framework | N/A | File list and syntax checks | Matches PRD non-goal | None
Non-goal: do not implement next PRD now | Next PRD is written and queued only | `dev-state/prd-queue-negative-proof-doc-test-coverage.md` | Queue row remains pending | Matches persistent-loop rule | Pending work remains by design

Residual risks:
- `env/tests/test.sh` verifies general queue-validation docs, but it does not yet assert that the new helper summary fields and raw-output markers are documented. The next PRD addresses that gap.

Follow-ups:
- Start the next iteration from `dev-state/prd-queue-negative-proof-doc-test-coverage.md`.

Commit/worktree status:
- Repository has no commits yet; files remain untracked in the initial worktree.

