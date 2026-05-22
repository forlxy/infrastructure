# Proposal: Test Script Literal Pattern Doc Coverage

Goal: add a lightweight guard so `env/tests/test.sh` continues to document the safe quoting convention for assertion patterns that include literal Markdown backticks.

Class: standard

References:
- `dev-state/prd-test-script-literal-pattern-doc-coverage.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-literal-pattern-doc-coverage.md` as the single pending queue item.
2. A lightweight check verifies that `env/tests/test.sh` still documents the literal-backtick assertion quoting convention.
3. The check does not run external tools beyond the existing Bash/grep-style structural validation.
4. Evidence records a syntax check and final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-test-script-literal-pattern-doc-coverage.md`
- `dev-state/evidence-test-script-literal-pattern-doc-coverage.md`
- `dev-state/prd-test-script-self-doc-patterns.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Introduce a shell linter dependency.
- Rewrite the test helper library.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Add a self-documentation assertion in `env/tests/test.sh` that reads the script file and checks for the literal-backtick quoting convention note.
2. Keep the check within the existing `assert_contains` style.
3. Run syntax checks, normal structural validation, focused helper checks, and hook JSON smoke.
4. Create and queue the next PRD handoff.

Verification:
- `bash -n env/tests/test.sh` passes.
- `bash env/tests/test.sh` passes against the real queue.
- `bash env/tests/queue-negative-proof.sh` passes.
- `bash env/tests/queue-negative-proof-output-check.sh` passes.
- `bash env/hooks/session-start` output parses as JSON.

