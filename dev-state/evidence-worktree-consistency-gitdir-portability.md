# Evidence: Worktree Consistency Gitdir Portability

Slice: `worktree-consistency-gitdir-portability`

Class: standard

Status: verified

Changed files:

- `env/tests/worktree-lane-state-consistency.sh`
- `env/tests/test-worktree-lane-state-consistency-gitdir-portability.sh`
- `dev-state/proposal-worktree-consistency-gitdir-portability.md`
- `dev-state/evidence-worktree-consistency-gitdir-portability.md`

Commands run:

- `bash env/tests/worktree-lane-state-consistency.sh` before fix from `F:/Develop/frastructure-portability-001`: FAIL; Git under WSL interpreted `F:/Develop/frastructure/.git/worktrees/frastructure-portability-001` as relative to the auxiliary worktree.
- `bash env/tests/worktree-lane-state-consistency.sh` after fix from `F:/Develop/frastructure-portability-001`: PASS; `git_context_source=explicit_gitdir`, active lane count `1`, Git worktree count `2`, active worktree path present.
- `bash env/tests/test-worktree-lane-state-consistency-gitdir-portability.sh`: PASS; live auxiliary `.git` file contains a Windows-style `gitdir:` path and the helper reports the expected active lane facts.
- `bash env/tests/test-worktree-lane-state-consistency-gitdir-portability.sh` after code-review fix from `F:/Develop/frastructure-portability-001`: PASS; expected worktree path assertion now uses fixed-string matching.
- `git diff --check`: PASS.
- `bash env/tests/test.sh`: PASS, 900 checks and 0 failures.

Manual checks:

- The fallback is read-only and only changes how the helper invokes Git when normal discovery fails.
- Existing output keys are preserved; `git_context_source` was added to expose whether normal discovery or explicit gitdir fallback was used.
- The focused proof does not create, remove, or mutate real worktrees. It only validates the already claimed `portability-001` worktree.
- Full-suite queue checks still report exactly one pending PRD while this lane is active.

Subagent or self-review:

- Worker subagent `Avicenna` reproduced the failure and confirmed that `wslpath` converts the Windows gitdir path to a usable WSL path.
- Main-agent takeover implemented the fix after the worker reported no file edits.
- Self-review checked that the change remains scoped to the helper, focused proof, and slice docs.
- Code-review subagent `Lovelace` found one medium evidence gap for the post-cleanup zero-active-lane main proof and one low regex robustness issue in the focused proof. The regex issue was fixed by switching the expected worktree line assertion to fixed-string matching. The zero-active-lane proof will be recorded after the auxiliary worktree is removed and the ledger returns to `0` active lanes.

Traceability table:

| Acceptance criterion | Evidence |
| --- | --- |
| Helper passes from main worktree when no auxiliary lane is active | Main-branch verification will rerun after merge and cleanup, when active lane count returns to `0`. |
| Focused proof covers Git-for-Windows auxiliary worktree with Windows `.git` gitdir | `env/tests/test-worktree-lane-state-consistency-gitdir-portability.sh` checks `.git` for a Windows-style `gitdir:` path and requires `git_context_source=explicit_gitdir`. |
| Main and auxiliary runs report consistent active worktree facts | Auxiliary helper run reports active lane count `1`, Git worktree count `2`, and active worktree missing count `0`; main helper run already reports the same lane facts while the lane is active. |
| No unclaimed real worktree mutation | The implementation adds no `git worktree add/remove` calls; lifecycle mutation stays in the already claimed lane flow. |
| Normal suite passes with exactly one pending PRD | `bash env/tests/test.sh`: PASS, 900 checks and 0 failures. |

Parallel lanes:

- Lane ID: `portability-001`.
- Worktree: `F:/Develop/frastructure-portability-001`.
- Branch: `lane/portability-001-worktree-consistency-gitdir-portability`.
- Main ledger recorded `subagent_running` before implementation.

Residual risks:

- The focused proof depends on running from the live auxiliary worktree because that is the real environment that exposes the Windows `gitdir:` issue.
- If `wslpath` is unavailable, Windows-style gitdir fallback keeps the original path and may still fail under WSL. The helper preserves normal Git discovery for non-WSL environments.

Follow-ups:

- None currently.

Commit/worktree status:

- Lane worktree implementation is verified and ready for commit.
