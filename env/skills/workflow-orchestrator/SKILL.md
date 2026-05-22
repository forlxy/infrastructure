---
name: workflow-orchestrator
description: Orchestrates the full Frastructure workflow automatically. Use when `/auto` is requested, when the user wants spec-plan-build-test-review-ship to run end to end, or when continuing until no actionable work remains.
---

# Workflow Orchestrator

## Overview

Run Frastructure as an autonomous development loop: discover work, create missing workflow artifacts, execute small verified slices, add aligned follow-up tasks when evidence reveals gaps, and stop only when the project has converged.

## When to Use

Use when the user wants the whole workflow to run automatically, asks to "keep going", or wants missing PRDs/tasks inferred and implemented.

Do not use for candidate ideas that cannot be tied to a clear project goal, or for irreversible choices such as credentials, production data deletion, billing, or policy decisions.

## Operating Contract

1. **Progress cannot silently stall**: every blocker must be classified, worked around, recorded, or escalated.
2. **Automation is the main path**: prefer deterministic commands, scripts, checklists, and evidence over manual-only review.
3. **Slices must be exact**: each implementation slice needs acceptance criteria, owned files, dependencies, verification, and evidence.
4. **Docs, tests, and code move together**: every behavior change must be reflected in task state and proof.
5. **Scope expands only by evidence**: add tasks from PRDs, closeouts, failed verification, TODOs, or high-risk gaps aligned with the project direction.
6. **Next requirement handoff is mandatory**: every autonomous iteration must write exactly one next requirement PRD before stopping or handing off; the following iteration starts from that PRD and must not silently rediscover a different first task.
7. **Worktree lane state is authoritative**: read `dev-state/worktree-state.md` before opening parallel lanes or resuming interrupted lane work, and let the main branch ledger control lane capacity, merge, cleanup, and recovery.

## Workflow

1. **Discover**
   - Read `AGENTS.md`, `README.md`, scaffold docs, existing `docs/*.md`, and any `dev-state/*` queue/proposal/evidence files.
   - Check `git status --short --branch`.
   - Find unchecked tasks, missing PRD/design/task docs, unfinished proposals, failed evidence, TODO-style commitments, and high-risk gaps.
   - If workflow artifacts are missing, create the minimum needed: goal, PRD, task list, queue, proposal, and evidence location.

2. **Route**
   - No accepted spec: run the equivalent of `/spec`.
   - Spec exists but tasks are missing or stale: run the equivalent of `/plan`.
   - Ready task exists: run the equivalent of `/build`.
   - Implementation changed behavior: run `/test`, then `/review`.
   - Release-ready milestone: run `/ship`.
   - Complexity or duplication blocks maintainability: run `/simplify`, then retest and review.

3. **Queue**
   - Maintain a queue in the repository convention. If none exists, use `dev-state/work-queue.md`.
   - Track: phase, PRD, slice, class, status, owner, owned files, blockers, fallback, evidence path, and last update.
   - Status values: `pending`, `proposal`, `review`, `applying`, `final_review`, `verifying`, `verified`, `blocked`, `committed`, `closed`, `closed_no_more_prd`.

4. **Decompose**
   - Split work into the smallest independently verifiable slices.
   - Each slice must include acceptance criteria, owned files, dependencies, verification command or manual proof, drift checks, and rollback or containment.
   - Mark slices as `parallel-safe`, `serialization-required`, or `blocked`.

5. **Propose**
   - Before editing, write or update a compact proposal with goal, class, references, acceptance criteria, owned files, non-goals, plan, dependencies, verification, review plan, rollback, and risks.
   - Keep the proposal narrow. If implementation needs new scope, revise the proposal before coding.

6. **Apply**
   - Implement only the approved slice.
   - Prefer TDD when practical.
   - Do not edit outside the owned files unless the proposal is updated.
   - Update docs, examples, task state, and evidence when behavior or workflow contracts change.

7. **Verify and Review**
   - Run focused checks first, then broader checks when risk justifies it.
   - Use `test-driven-development`, `code-review-and-quality`, `code-simplification`, or `shipping-and-launch` as routed sub-workflows when their trigger conditions apply.
   - If agents are available, use reviewer roles for non-trivial or risky changes. If not, record an explicit self-review checklist.

8. **Evidence**
   - Record changed files, commands run, skipped checks with reasons, manual checks, review findings, residual risks, follow-ups, and git status.
   - Include a traceability table mapping each acceptance criterion or non-goal to changed files, verification, docs, and residual risk.

9. **Rediscover**
   - After every verified slice, failed verification, closeout, or promoted gap, run discovery again.
   - Add new tasks only when they are aligned, actionable, and supported by evidence.
   - Promote at most one new PRD per discovery cycle unless the user explicitly asks for exhaustive hardening.
   - Before ending an autonomous iteration, write one next requirement PRD, add it to the queue as the next pending slice, and record that the next iteration must start there.

## Parallel Worktree/Subagent Lanes

Use this protocol before parallel development and on recovery from an interrupted autonomous run:

1. Read `dev-state/worktree-state.md` before opening parallel lanes or resuming interrupted lane work.
2. Keep at most two active worktree/subagent lanes; if two lanes are already active, finish, merge, or block an existing lane before starting another one.
3. Claim the lane before spawning a subagent or creating a worktree, recording the lane id, branch, worktree path, owner, PRD, slice, owned files, status, merge target, and cleanup status.
4. If `git rev-parse --verify HEAD` fails, do not create Git worktrees; record the unborn `HEAD` constraint and use the main worktree or a docs-only fallback.
5. On resume, reconcile `dev-state/worktree-state.md` with `git worktree list --porcelain` before continuing lane work.
6. Merge completed lane work back into `master` before `git worktree remove`, then rerun required main-branch checks.
7. Delete or archive the lane state after successful merge and worktree cleanup so the active lane count decreases.

## Heuristic Task Promotion

Promote a gap into a task or PRD when all are true:

1. It protects the current product direction or acceptance criteria.
2. It removes material risk in correctness, tests, security, performance, accessibility, observability, release readiness, or developer workflow.
3. It can be verified with a concrete command, artifact, or manual proof.
4. It does not contradict accepted non-goals.

Batch lower-value ideas as future candidates instead of implementing them immediately.

## Blocker Handling

When a command, dependency, or service fails:

1. Classify it as `blocking`, `non-blocking with fallback`, or `environmental`.
2. Retry once only with a changed hypothesis or a narrower command.
3. If still blocked, choose a deterministic fallback, isolate the failing component, or record a blocker note.
4. Continue the next dependency-valid unblocked slice when one exists.
5. Ask the user only when product direction, credentials, policy, or irreversible behavior is unclear.

## Stop Conditions

Stop at `closed` only for a bounded user request.

For autonomous continuation, stop only at `closed_no_more_prd`, after two consecutive discovery passes find:

- no missing workflow artifact needed for the current goal;
- no unchecked or blocked-but-actionable task;
- no unfinished proposal or evidence gap;
- no high-risk actionable gap worth promoting;
- no failed verification or review finding that should be fixed now.
- exactly one next requirement PRD has been written for the following iteration, unless the user explicitly asked to terminate the loop.

## Common Rationalizations

| Shortcut | Response |
|----------|----------|
| "The task list is empty, so we are done." | Run discovery twice and inspect evidence, closeouts, TODOs, and failed checks. |
| "A new gap is interesting, so implement it." | Promote only aligned, actionable, verifiable gaps; batch the rest as future candidates. |
| "The tool failed, so stop." | Classify the blocker, try a changed fallback, and continue another unblocked slice if available. |
| "Docs can be updated later." | Workflow, behavior, task state, and evidence must stay synchronized. |
| "One big pass is faster." | Use small verified slices so review and rollback stay precise. |
| "There is no next task, so no next PRD is needed." | Write a narrow workflow-quality, verification, docs-sync, or audit PRD so the next iteration has an explicit starting point. |

## Red Flags

- Creating scope from curiosity rather than project evidence.
- Marking tasks done without verification and traceability.
- Re-running the same failing command without a new hypothesis.
- Continuing after docs, tests, and implementation disagree.
- Stopping after creating a PRD when that PRD contains actionable tasks.
- Ending an autonomous iteration without a next requirement PRD for the following iteration.
- Shipping with unresolved high-confidence review findings.

## Verification

- Queue status matches the actual next action and evidence.
- Every completed slice has acceptance criteria, changed files, verification, and residual risk recorded.
- Newly discovered tasks are either implemented, blocked with evidence, or classified as future candidates.
- A next requirement PRD exists and is queued before autonomous handoff.
- Parallel lane work is reconciled through `dev-state/worktree-state.md`, including capacity, claim, merge-back, cleanup, and lane-state deletion or archive.
- Two clean discovery passes are recorded before `closed_no_more_prd`.
- `env/tests/test.sh` passes after changing Frastructure skills or commands.
