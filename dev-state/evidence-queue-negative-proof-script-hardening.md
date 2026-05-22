# Evidence: Queue Negative Proof Script Hardening

Slice: queue-negative-proof-script-hardening

Class: standard

Status: verified

Changed files:
- `env/tests/queue-negative-proof.sh`
- `dev-state/queue-validation.md`
- `dev-state/proposal-queue-negative-proof-script-hardening.md`
- `dev-state/evidence-queue-negative-proof-script-hardening.md`
- `dev-state/prd-queue-negative-proof-output-contract.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Commands run:
- Starting queue read: single pending row pointed to `dev-state/prd-queue-negative-proof-script-hardening.md`.
- `bash -n env/tests/test.sh`: PASS.
- `bash -n env/tests/queue-negative-proof.sh`: PASS.
- `bash env/tests/queue-negative-proof.sh`: PASS. The helper ran `env/tests/test.sh` against a temporary zero-pending queue, captured the expected pending-count failures (`Work queue 有且仅有一个 pending 下一轮需求` and pending-row path/evidence assertions), and ended with `queue-negative-proof: PASS expected failure captured; real queue still has 1 pending row`.
- `bash env/tests/test.sh`: PASS, 55 checks.
- `bash env/hooks/session-start` redirected to a temp file and parsed with PowerShell `ConvertFrom-Json`: PASS, `json-ok`.

Manual checks:
- This iteration started from the single pending handoff row for `dev-state/prd-queue-negative-proof-script-hardening.md`.
- The negative proof now runs through `bash env/tests/queue-negative-proof.sh`, so the caller does not need inline Bash embedded in PowerShell.
- The helper mutates only a temporary copy of `dev-state/work-queue.md` and verifies the real queue still has one pending row before exiting successfully.
- `dev-state/prd-queue-negative-proof-output-contract.md` was created as the next requirement and intentionally left pending for the following iteration.

Subagent or self-review:
- Self-review checked that the helper uses a temporary queue copy, sets `FRASTRUCTURE_QUEUE_FILE` only for the child test process, traps temporary-directory cleanup, and does not change the queue table schema.
- No subagent was used because the user did not explicitly request subagents in this turn.

Traceability table:

PRD criterion or non-goal | Behavior or contract changed | Changed files | Verification or manual proof | Doc update or non-update reason | Residual risk
--- | --- | --- | --- | --- | ---
1. Started from this PRD | Queue had one pending row for `prd-queue-negative-proof-script-hardening.md` at iteration start | `dev-state/work-queue.md` | Starting queue read | Evidence records starting state | None
2. Reliable invocation documented or implemented | Added `bash env/tests/queue-negative-proof.sh` helper | `env/tests/queue-negative-proof.sh`, `dev-state/queue-validation.md` | `bash env/tests/queue-negative-proof.sh` PASS | Queue validation docs now name the helper | Helper output is still verbose because it includes raw failing test output
3. Avoid persistent invalid queue state | Helper edits only a temp copy and checks the real queue count after the negative proof | `env/tests/queue-negative-proof.sh` | Helper final line confirmed real queue still has 1 pending row; real `bash env/tests/test.sh` passed | Documented temp-copy behavior | None
4. Evidence records negative and positive tests | Evidence records helper failure capture and final real-queue pass | `dev-state/evidence-queue-negative-proof-script-hardening.md` | Negative helper PASS; real queue test PASS, 55 checks | Required by PRD | None
5. New next PRD queued | Created `prd-queue-negative-proof-output-contract.md` and queued it pending | `dev-state/prd-queue-negative-proof-output-contract.md`, `dev-state/work-queue.md` | Final queue validation pending row points to next PRD | Satisfies persistent-loop handoff rule | Next PRD remains intentionally pending
Non-goal: no full framework | Added one Bash helper only | `env/tests/queue-negative-proof.sh` | File list and syntax checks | Matches PRD non-goal | None
Non-goal: no schema change | Queue table columns unchanged | `dev-state/work-queue.md` | Real queue test PASS | Matches PRD non-goal | None
Non-goal: do not implement next PRD now | Next PRD is written and queued only | `dev-state/prd-queue-negative-proof-output-contract.md` | Queue row remains pending | Matches persistent-loop rule | Pending work remains by design

Residual risks:
- The helper prints the full failing `env/tests/test.sh` output. That is useful for diagnosis but noisier than a stable compact proof record; the next PRD addresses this.

Follow-ups:
- Start the next iteration from `dev-state/prd-queue-negative-proof-output-contract.md`.

Commit/worktree status:
- Repository has no commits yet; files remain untracked in the initial worktree.

