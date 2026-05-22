# PRD: Test Script Self-Doc Helper Negative Proof

## Goal

Re-run the missing-comment negative proof after routing the literal-backtick convention check through the new `comment_lines` helper.

## Context

`test-script-self-doc-comment-helper` replaced open-coded comment extraction with a local helper in `env/tests/test.sh`. The positive suite passed, but the earlier missing-comment negative proof should be re-captured against the helper-based implementation to prove the guard still fails for the expected reason.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A backup/restore proof removes the literal-backtick convention comment and shows `bash env/tests/test.sh` fails for the expected self-documentation assertion.
3. The real repository `env/tests/test.sh` is restored after the proof.
4. Evidence records the expected failure signal and final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not leave `env/tests/test.sh` without the convention note.
- Do not add external dependencies or a full test framework.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-self-doc-helper-negative-proof`: capture the expected failure for the helper-based missing-comment case, restore the script, verify, record evidence, and create the next PRD handoff.

