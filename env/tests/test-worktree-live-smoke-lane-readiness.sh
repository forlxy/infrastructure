#!/usr/bin/env bash
set -euo pipefail

expected_branch="lane/smoke-lane-001-worktree-live-smoke-lane"
expected_worktree_suffix="/frastructure-smoke-lane-001"

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

git_cmd=(git)
if ! repo_root="$("${git_cmd[@]}" rev-parse --show-toplevel 2>/dev/null)"; then
  if command -v git.exe >/dev/null 2>&1 && repo_root="$(git.exe rev-parse --show-toplevel 2>/dev/null)"; then
    git_cmd=(git.exe)
  else
    fail "not inside a git worktree"
  fi
fi
repo_root="${repo_root//$'\r'/}"
case "${repo_root}" in
  *"${expected_worktree_suffix}") ;;
  *) fail "unexpected worktree root: ${repo_root}" ;;
esac

current_branch="$("${git_cmd[@]}" branch --show-current 2>/dev/null)" || fail "could not determine current branch"
current_branch="${current_branch//$'\r'/}"
[[ "${current_branch}" == "${expected_branch}" ]] || fail "expected branch ${expected_branch}, got ${current_branch:-<detached>}"

head_oid="$("${git_cmd[@]}" rev-parse --verify HEAD 2>/dev/null)" || fail "HEAD is not valid"
head_oid="${head_oid//$'\r'/}"
[[ "${head_oid}" =~ ^[0-9a-f]{40}$ ]] || fail "HEAD is not a 40-character object id: ${head_oid}"

worktree_list="$("${git_cmd[@]}" worktree list --porcelain 2>/dev/null)" || fail "could not query git worktree list"
worktree_list="${worktree_list//$'\r'/}"
[[ -n "${worktree_list}" ]] || fail "git worktree list returned no output"

if ! grep -Fqx "worktree ${repo_root}" <<<"${worktree_list}"; then
  fail "current worktree root is missing from git worktree list"
fi

if ! grep -Fqx "branch refs/heads/${expected_branch}" <<<"${worktree_list}"; then
  fail "expected lane branch is missing from git worktree list"
fi

printf 'PASS: lane worktree readiness verified\n'
printf 'worktree: %s\n' "${repo_root}"
printf 'branch: %s\n' "${current_branch}"
printf 'HEAD: %s\n' "${head_oid}"
printf 'git worktree list: query ok\n'
