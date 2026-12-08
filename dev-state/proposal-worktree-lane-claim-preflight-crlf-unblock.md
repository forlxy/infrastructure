# Proposal: Worktree Lane Claim Preflight CRLF Unblock

## Goal

Fix the lane-claim preflight parser so Windows-normalized Markdown values do not block real lane claims.

## Context

While claiming the next pending PRD lane, `env/tests/worktree-lane-claim-preflight.sh` reported `remaining_lane_capacity=unknown` and `capacity_full` even though `dev-state/worktree-state.md` recorded `Active lane count: 0` and `Maximum active lanes: 2`. The parsed `Maximum active lanes` value retained a carriage return, so the unsigned-integer guard failed.

## File List

- Modify `env/tests/worktree-lane-claim-preflight.sh`
- Modify `env/tests/test.sh`
- Create `dev-state/proposal-worktree-lane-claim-preflight-crlf-unblock.md`
- Create `dev-state/evidence-worktree-lane-claim-preflight-crlf-unblock.md`
- Update `dev-state/work-queue.md`
- Update `dev-state/completion-audit.md`

## Non-goals

- Do not claim or create the pending PRD lane in this unblocker commit.
- Do not change lane capacity rules.
- Do not change the single pending PRD handoff.

## Implementation Plan

1. Trim CRLF and surrounding whitespace in preflight parsed numeric fields.
2. Add normal-suite source assertions proving the trim remains in the helper.
3. Verify preflight reports available capacity against the current ledger.
4. Rerun the lane-claim helper proof, full-capacity negative proof, normal suite, queue proof, and worktree consistency checks.

