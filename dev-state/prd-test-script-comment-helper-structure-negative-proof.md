# PRD: Test Script Comment Helper Structure Negative Proof

## Goal

Prove the `env/tests/test.sh` helper-structure assertions fail for the intended reasons when the `comment_lines` helper definition or its self-documentation usage is removed or changed.

## Context

`test-script-comment-helper-structure-check` added structural assertions that guard the local `comment_lines` helper and the `test_script_comments="$(comment_lines "$0")"` usage. A focused negative proof should show those checks are not merely counted as passing assertions, but actually fail when the protected structure drifts.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A backup/restore negative proof removes or changes the `comment_lines()` helper definition and captures the expected helper-definition assertion failure.
3. A backup/restore negative proof changes the `test_script_comments="$(comment_lines "$0")"` usage and captures the expected helper-usage assertion failure.
4. The real `env/tests/test.sh` is restored after the negative proofs.
5. Evidence records negative proof failures, syntax checks, and a final passing real-queue test.
6. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not add a shell linter dependency.
- Do not leave `env/tests/test.sh` modified by a negative proof.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-comment-helper-structure-negative-proof`: run temporary backup/restore mutations against `env/tests/test.sh`, prove both structure assertions fail for expected reasons, restore the real script, verify the suite, record evidence, and create the next PRD handoff.

