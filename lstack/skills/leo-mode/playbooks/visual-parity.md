### Visual parity

**You own pixel-exact equivalence. The baseline is the spec. You do not touch it.** Equivalence is verified by image diff, not by eye.

On scpbackend this covers page conversions, `jbs-convert` (buyer pages) and `jb-ui-convert` (seller pages). Follow the converting skill's own steps. This playbook sets the loop and the bar. Its tools give side-by-side screenshots with no diff number, so there you read every image yourself (step 4).

1. Establish the baseline first, before any migration: a visual regression harness that screenshots the current component across its states, plus the target when matching two implementations. No baseline, no parity claim. A blocking prerequisite, not a follow-up. For jbs the baseline is the old page rendered with `render-buyer.py`. jb-ui changes the look on purpose, so its bar is jb-ui-convert's step 7 checks in place of a baseline.
2. Anti-shortcut clauses, stated and held: no harness modifications, no baseline tampering, no component restructuring to make a diff pass. If the baseline looks wrong, stop and ask, don't edit it.
3. Migrate one component at a time. Parallelize across worktrees, one owner per component (the **separate-before-serializing-shared-state** principle skill). On scpbackend the owner is a `leo-agent` per page. Rendering is local, so parallel pages need no VM. Only the site check in step 4 waits for the live mutagen session. Shared primitives migrate first as a blocking phase.
4. Verify each component against its baseline via image diff on the matching surface via the control skill. A nonzero diff is a fail. Investigate the pixel delta. `/loop` per component until the diff is zero. On scpbackend, read every screenshot yourself, desktop and phone, empty states and dialogs, and list each difference. For jbs any difference fails unless it is a deliberate normalization listed for Leo to decide. Then drive the page's interactions with Playwright on the site. This overrides the converters' rule that runtime checks belong to the user. Hand Leo a UAT list only for silent-break risks such as JS batch actions.
5. Run **Opening a PR** per component or per safe batch. On scpbackend, finish as Feature steps 6 to 9, one commit per page within the size limits.

**Reply:** components migrated, the diff result for each, the baseline harness location, what's left.
