# PRD: Test Script Literal Pattern Negative Proof

## Goal

Prove the new `env/tests/test.sh` self-documentation check fails if the literal-backtick assertion quoting convention note is removed.

## Context

`test-script-literal-pattern-doc-coverage` added a lightweight self-check that verifies `env/tests/test.sh` still documents the safe assertion quoting convention for literal Markdown backticks. The next iteration should capture a deterministic negative proof that the check protects against accidental removal.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. A temporary-copy or backup/restore proof removes the convention note and shows `bash env/tests/test.sh` fails for the expected self-documentation assertion.
3. The real repository `env/tests/test.sh` is restored or left unmodified after the negative proof.
4. Evidence records the expected failure signal and final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not leave `env/tests/test.sh` without the convention note.
- Do not add external dependencies or a full test framework.
- Do not change the queue table schema.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-literal-pattern-negative-proof`: capture the expected failure for a temporary missing convention note, restore the real script, verify, record evidence, and create the next PRD handoff.

