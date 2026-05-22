# PRD: Test Script Self-Doc Comment Helper

## Goal

Make comment-only self-documentation checks in `env/tests/test.sh` clearer and less error-prone.

## Context

`test-script-literal-pattern-negative-proof` hardened the literal-backtick convention guard by scanning only comment lines. That prevents the check from matching its own assertion pattern, but the comment-line extraction is currently open-coded. A tiny local helper can make future self-documentation checks easier to read without introducing dependencies.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. `env/tests/test.sh` has a small local helper or equivalent clear structure for checking comments-only self-documentation.
3. The literal-backtick convention check uses that helper or structure.
4. Evidence records a syntax check and final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not rewrite the whole test helper library.
- Do not add external dependencies.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-self-doc-comment-helper`: clarify the comment-only self-documentation check, verify the suite, record evidence, and create the next PRD handoff.

