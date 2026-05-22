# PRD: Test Script Literal Backtick Assertions

## Goal

Reduce the chance of future shell command-substitution bugs when `env/tests/test.sh` asserts documentation strings that include literal Markdown backticks.

## Context

`queue-negative-proof-self-check-doc-coverage` initially added an assertion pattern containing `` `bash env/tests/test.sh` `` inside double quotes. Bash treated the backticks as command substitution, causing the normal suite to hang until timeout. The fix was to single-quote that literal pattern. The next iteration should harden this convention so future doc assertions with backticks are easier to write safely.

## Acceptance Criteria

1. The next iteration starts from this PRD as the single pending queue item.
2. The test script or nearby documentation makes the safe quoting convention for literal backtick assertion patterns explicit.
3. At least one existing backtick-containing assertion is expressed in the safer convention.
4. Evidence records a syntax check and final passing real-queue test.
5. At the end of that iteration, a new next-requirement PRD is written and queued for the following iteration.

## Non-goals

- Do not rewrite the whole test helper library.
- Do not change the queue table schema.
- Do not add external dependencies or a full test framework.
- Do not implement this PRD in the same iteration that created it.

## Suggested Slice

`test-script-literal-backtick-assertions`: document or lightly refactor literal backtick assertions, verify the suite, record evidence, and create the next PRD handoff.

