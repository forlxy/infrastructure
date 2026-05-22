# Proposal: Test Script Literal Backtick Assertions

Goal: make the safe quoting convention explicit for `env/tests/test.sh` assertions that include literal Markdown backticks, reducing the chance of accidental shell command substitution.

Class: standard

References:
- `dev-state/prd-test-script-literal-backtick-assertions.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-literal-backtick-assertions.md` as the single pending queue item.
2. The test script or nearby documentation makes the safe quoting convention for literal backtick assertion patterns explicit.
3. At least one existing backtick-containing assertion is expressed in the safer convention.
4. Evidence records a syntax check and final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-test-script-literal-backtick-assertions.md`
- `dev-state/evidence-test-script-literal-backtick-assertions.md`
- `dev-state/prd-test-script-literal-pattern-doc-coverage.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Rewrite the whole test helper library.
- Change the queue table schema.
- Add external dependencies or a full test framework.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a short comment near the queue-validation doc assertions explaining that literal patterns containing Markdown backticks must use single quotes.
2. Keep or adjust existing backtick-containing assertions to use single-quoted literal patterns.
3. Run syntax checks, the normal structural suite, focused negative-proof checks, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash env/tests/test.sh` passes against the real queue.
- `bash env/tests/queue-negative-proof.sh` passes.
- `bash env/tests/queue-negative-proof-output-check.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.

