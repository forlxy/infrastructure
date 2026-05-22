# Worktree Live Smoke Lane Evidence

## Scope

- PRD: `dev-state/prd-worktree-live-smoke-lane.md`
- Lane worktree: `F:/Develop/frastructure-smoke-lane-001`
- Lane branch: `lane/smoke-lane-001-worktree-live-smoke-lane`
- Owned files changed:
  - `env/tests/test-worktree-live-smoke-lane-readiness.sh`
  - `dev-state/evidence-worktree-live-smoke-lane.md`

## Implementation

Added a deterministic, read-only Bash smoke readiness script that verifies:

- The command is running inside the expected auxiliary worktree path.
- The current branch is `lane/smoke-lane-001-worktree-live-smoke-lane`.
- `HEAD` resolves to a valid 40-character object id.
- `git worktree list --porcelain` can be queried.
- The current worktree and lane branch are present in `git worktree list --porcelain`.

The script does not mutate files, create commits, create branches, add/remove worktrees, or edit the main lane ledger.

## Commands

Commands to run from `F:/Develop/frastructure-smoke-lane-001`:

```bash
bash -n env/tests/test-worktree-live-smoke-lane-readiness.sh
bash env/tests/test-worktree-live-smoke-lane-readiness.sh
git status --short --branch
```

## Verification Results

Run from `F:/Develop/frastructure-smoke-lane-001`.

```text
$ bash -n env/tests/test-worktree-live-smoke-lane-readiness.sh
exit 0
```

```text
$ bash env/tests/test-worktree-live-smoke-lane-readiness.sh
PASS: lane worktree readiness verified
worktree: F:/Develop/frastructure-smoke-lane-001
branch: lane/smoke-lane-001-worktree-live-smoke-lane
HEAD: 2a834be5bc23adb8d5845d07ef659ea0c574223a
git worktree list: query ok
exit 0
```

```text
$ git status --short --branch
## lane/smoke-lane-001-worktree-live-smoke-lane
exit 0
```

Lane commit:

```text
2a834be5bc23adb8d5845d07ef659ea0c574223a Add live worktree smoke lane readiness check
```

Main integration:

```text
ba853cbb2a3133137b12538b3ad22c57e8584384 merge: integrate smoke worktree lane
```

Main cleanup state:

```text
dev-state/worktree-state.md marked smoke-lane-001 as cleanup_pending after merge.
```

## Residual Risks

- This smoke test proves lane identity and basic Git worktree visibility only; it does not validate main-worktree ledger cleanup or merge-back behavior.
- The expected branch and worktree suffix are intentionally lane-specific, so this script is not a reusable generic worktree test.
- In this PowerShell-hosted environment, `bash` resolves to WSL. The script falls back to `git.exe` when WSL Git cannot read a Git-for-Windows worktree gitdir.

## Merge Notes

- Merge source branch: `lane/smoke-lane-001-worktree-live-smoke-lane`
- Integration target: `master`
- Main-worktree ledger files were not edited by this slice.
