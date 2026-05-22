# Proposal: Test Script Comment Helper Structure Proof Script

Goal: add a repeatable Bash helper that automates the `comment_lines` helper-structure negative proof and restores `env/tests/test.sh` before exit.

Class: standard

References:
- `dev-state/prd-test-script-comment-helper-structure-proof-script.md`
- `env/tests/test.sh`
- `env/tests/test-script-comment-helper-structure-proof.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-comment-helper-structure-proof-script.md` as the single pending queue item.
2. A Bash helper under `env/tests/` runs the helper-definition negative proof and requires the expected assertion failure.
3. The helper also runs the helper-usage negative proof and requires the expected assertion failure.
4. The helper restores `env/tests/test.sh` before exit.
5. Evidence records helper output, syntax checks, and a final passing real-queue test.
6. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test-script-comment-helper-structure-proof.sh`
- `env/tests/test.sh`
- `dev-state/proposal-test-script-comment-helper-structure-proof-script.md`
- `dev-state/evidence-test-script-comment-helper-structure-proof-script.md`
- `dev-state/prd-test-script-comment-helper-structure-proof-output-check.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Add a shell linter dependency.
- Require external services or API calls.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add `env/tests/test-script-comment-helper-structure-proof.sh`.
2. Use a backup/restore trap because `test.sh` derives repo paths from its own location.
3. Mutate only one structure contract at a time, require a non-zero exit and the expected assertion message, then restore the script.
4. Run syntax checks, the helper, the normal structural suite, the existing focused queue output check, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test-script-comment-helper-structure-proof.sh` passes.
- `bash env/tests/test-script-comment-helper-structure-proof.sh` passes and reports both expected failures plus `restored_match=true`.
- `bash env/tests/test.sh` passes against the real queue after the helper.
- Existing queue negative-proof checks and hook JSON smoke still pass.

