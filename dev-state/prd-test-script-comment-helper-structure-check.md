# PRD: Test Script Comment Helper Structure Check

## Goal

Add a lightweight structural guard that verifies `env/tests/test.sh` still defines and uses the local `comment_lines` helper for comments-only self-documentation checks.

## Context

`test-script-self-doc-comment-helper` added a local `comment_lines` helper, and `test-script-self-doc-helper-negative-proof` re-proved the missing-comment guard after that refactor. The normal suite still does not explicitly assert that the helper structure remains present. A small self-check can prevent future drift back to open-coded comment extraction.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `env/tests/test.sh` verifies that its `comment_lines` helper definition remains present.
3. `env/tests/test.sh` verifies that the literal-backtick convention check uses `comment_lines "$0"`.
4. Evidence records a syntax check and final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a shell linter dependency.
- Do not rewrite the test helper library.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-check`: add lightweight self-structure assertions, verify the suite, record evidence, and create the next PRD handoff.

