# Worktree Consistency Gitdir Portability

## Goal

Make the worktree lane consistency helper reliable when invoked from either the main worktree or a Git-for-Windows auxiliary worktree, including WSL Bash sessions that cannot directly resolve a Windows-style `.git` gitdir path.

## Acceptance Criteria

- `bash env/tests/worktree-lane-state-consistency.sh` passes from the main worktree when no auxiliary lane is active.
- A focused proof covers invocation from a Git-for-Windows auxiliary worktree where `.git` contains a Windows-style `gitdir:` path.
- The helper reports the same lane count and active worktree path facts when run from main or the auxiliary worktree.
- The implementation does not create, remove, or mutate real worktrees except inside an explicitly claimed lane or an isolated temporary proof fixture.
- `bash env/tests/test.sh` passes with exactly one pending next PRD.

## Non-Goals

- Do not recreate the completed `cleanup-coverage-001` lane.
- Do not resume the older recursive documentation-negative-proof chain in this slice.
- Do not raise the active lane limit above 2.

## Verification

- `bash env/tests/worktree-lane-state-consistency.sh`
- Focused portability proof selected by the implementation.
- `bash env/tests/test.sh`
