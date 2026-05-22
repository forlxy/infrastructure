# Proposal: Test Script Literal Pattern Negative Proof

Goal: prove the literal-backtick assertion convention guard fails when the convention note is removed, while keeping the real `env/tests/test.sh` restored and valid afterward.

Class: standard

References:
- `dev-state/prd-test-script-literal-pattern-negative-proof.md`
- `env/tests/test.sh`
- `dev-state/work-queue.md`

Acceptance criteria:
1. This iteration starts from `dev-state/prd-test-script-literal-pattern-negative-proof.md` as the single pending queue item.
2. A temporary-copy or backup/restore proof removes the convention note and shows `bash env/tests/test.sh` fails for the expected self-documentation assertion.
3. The real repository `env/tests/test.sh` is restored or left unmodified after the negative proof.
4. Evidence records the expected failure signal and final passing real-queue test.
5. A new next-requirement PRD is written and queued as pending for the following iteration.

Owned files:
- `env/tests/test.sh`
- `dev-state/proposal-test-script-literal-pattern-negative-proof.md`
- `dev-state/evidence-test-script-literal-pattern-negative-proof.md`
- `dev-state/prd-test-script-comment-self-check-helper.md`
- `dev-state/work-queue.md`
- `dev-state/completion-audit.md`

Non-goals:
- Leave `env/tests/test.sh` without the convention note.
- Add external dependencies or a full test framework.
- Change the queue table schema.
- Implement the following iteration's PRD in this iteration.

Implementation plan:
1. Harden the existing self-documentation check so it scans comment lines only; otherwise the assertion can match its own pattern string.
2. Use a backup/restore proof that temporarily removes the convention comment, runs `bash env/tests/test.sh`, and expects the self-documentation assertion failure.
3. Restore `env/tests/test.sh` in a `finally` block and verify the convention note is present.
4. Run syntax checks, the normal structural suite, focused helper checks, and hook JSON smoke.
5. Create and queue the next PRD handoff.

Verification:
- Negative proof output includes a non-zero exit and `Test script 说明 literal backtick assertion 安全写法` failure.
- Restore proof confirms the convention note is present after the negative proof.
- `bash env/tests/test.sh` passes against the real queue.
- `bash -n env/tests/test.sh`, `bash env/tests/queue-negative-proof.sh`, `bash env/tests/queue-negative-proof-output-check.sh`, and hook JSON smoke pass.

