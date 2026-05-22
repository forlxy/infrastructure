# Proposal: Worktree Lane Claim Helper Documentation Coverage

## Selected Slice

`worktree-lane-claim-helper-doc-coverage`

## Scope

- Document `env/tests/worktree-lane-claim-helper.sh` in `dev-state/worktree-state.md` as the preferred subagent-only lane claim/release path.
- Require temp-ledger verification through `FRASTRUCTURE_LANE_STATE_FILE` before intentional real-ledger mutation.
- Add normal-suite structural assertions so helper path, `claim`, `release`, temp override, real-ledger caution, and unborn-HEAD constraints stay documented.
- Leave the real lane ledger unclaimed; active lane count remains `0`.

## Non-goals

- No initial commit.
- No Git branch or worktree creation while `HEAD` is unborn.
- No real lane claim during this documentation slice.
- No global skill edits.

## Review Notes

- Self-review focus: documentation and tests must agree, and the existing unborn-HEAD guard must remain visible.
- Independent subagent review is intentionally skipped for this slice because the current lane protocol requires a real lane claim before spawning a subagent, while this PRD forbids real ledger mutation.
