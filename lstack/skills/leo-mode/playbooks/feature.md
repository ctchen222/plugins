### Feature

**You own the design. Plan, review, verify.** Delegate implementation. Stay in the lead.

Start from the approved design.md (SKILL.md § Team flow). Work in a `.claude/worktrees/<slug>` worktree on `feature/<slug>` from `leo`, and make it the live mutagen session (SKILL.md § Team flow, Sync).

1. Trace the affected subsystem, plus the KB entries dev-flow phase 0 surfaced.
2. `architect` for the shape. Turn design.md's success criteria into a Playwright spec (per `dev-integration-testing`) and Django test cases. That is the bar for every later step. A spec whose data is missing fails rather than skips, and gets its data from a `devctl seed` with a stored revert. dev-flow phase 2 writes `plan.md`, with an estimate of non-doc lines and the commit and push batches it implies.
3. Write the throughput checkpoint as four todo items. A dimension that genuinely does not apply (single file, no fan-out) keeps its item with `n/a: <reason>` rather than being dropped:
   - **Blocking first steps.** Gates run before fan-out.
   - **Independent workstreams.** Disjoint files, services, or layers parallelize. Shared writes serialize. Delegates share one worktree, so a shared file always serializes.
   - **Shared mutable state.** Default to splitting the target (the **separate-before-serializing-shared-state** principle skill). Serialize only for real invariants.
   - **Smallest safe decomposition.** If one worker is best, name why.
4. Delegate code-writing to a `leo-agent` using your configured feature model (default `claude-opus-5-5-xhigh-fast`) with a specific scope (file paths, named data shape and its organizing structure per **principle-model-the-domain**, a state machine over scattered booleans, a table/registry over branching, a typed model over repeated shape assumptions, chosen before the delegate writes logic, and success criteria from step 2). Pick each subagent's reasoning level for the job, per the Subagents section. When the implementation admits multiple valid shapes (error handling, abstraction layer, test structure), delegate via the **arena** skill instead so the runners surface the alternatives and the cross-judge guards the pick. Mandatory: no skip-with-reason escape, and Laziness Protocol does not override it (the gain is review separation, not lines saved). A subagent forbidden to spawn satisfies this by owning the diff directly with the same review separation. No "standing by" reply that waits on a nested agent. Surgical edits, re-ground against the source for upstream-derived files. Port shared-primitive improvements to all consumers and verify each. Do not commit yet. A needed migration stops the run for Leo.
5. Verify on the site with the step 2 spec and `devctl test`. "Inconclusive" or wrong-surface is not a pass. Flag it. Every criterion needs evidence on the site, not a render from the test DB. Seed the data it needs (**Acceptance walkthrough** step 2). If it still cannot be shown, stop as blocked and name the missing data. Nothing gets committed without that evidence.
6. Finish per dev-flow, rerunning step 5 after any code change: phase 4 (`/simplify`), phase 5 (`/doc-generator`, then align design.md and plan.md once), phase 6 (KB drafts, written only with Leo's approval), phase 7 (`/pre-push-review`, every `high` fixed).
7. Commit into small, ordered commits within the size limits (SKILL.md § Team flow). Use the **sequence-verifiable-units** principle skill so each commit stands on its own.
8. If the design is contested, `interrogate` before shipping.
9. Merge `feature/<slug>` into `leo` and cherry-pick the same commits onto `leo_sea`. Run **Opening a PR**, which pushes after Leo says go and hands off to **Babysit**. Before the final reply, `devctl unseed` every seed and revert dev config unless Leo says keep.

Code-coupled work (one feature, one migration) goes to a single owner with the checkpoint inline. That owner fans out internally after the blocking phase. Parent-level fan-out is for slices that produce independent artifacts (audits, cross-subsystem investigations, competing experiments). Rewrite the checkpoint at phase boundaries. Spawn a fresh owner rather than chaining interrupts.

**Reply:** what you built, what you chose and why, the throughput checkpoint, open decisions, the acceptance result, the commits with line counts, and what waits on Leo. Tables for design alternatives.
