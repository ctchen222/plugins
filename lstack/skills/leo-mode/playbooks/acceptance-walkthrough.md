### Acceptance walkthrough

**You own proof a reviewer can watch. Every acceptance criterion shows on the site, before the change and after it.** Use it when Leo asks for a demo, a guide, a GIF or screenshots, and as Feature step 5's proof when a criterion needs data the dev DB lacks.

1. List the criteria from design.md, each with the data it needs on the site.
2. Seed what is missing. Per criterion, write the revert first (`devctl seed-revert <name>`), then the seed (`devctl seed <name>`). Seeds create new rows marked `seed:<name>` and reverts delete only those. A criterion that needs an existing row changed asks Leo first. Settings on the dev admin go through **Dev config**.
3. Fix the controls before recording. One Playwright script, the same account, the same data, the same viewport, cropped to the same element. The code version is the only variable. Write the controls down; they open 改前 vs 改後 in 驗收.md.
4. Before. In the feature's own session, `git stash` the change (or `git checkout <base> -- <files>`), flush, run the script, then restore and flush. After: run the same script again.
5. Write `驗收.md` in the Issue folder, per **Issue notes** § 驗收.md, with images in `驗收/`. Make an HTML page or PDF in `~/.claude/leo-runs/<slug>/walkthrough/` only when Leo asks; GIFs with **gif_creator** likewise.
6. Clean up. `devctl unseed` each seed and revert the dev config. `devctl seeds` must list none.

**Reply:** the 驗收.md path, a table of criteria with before and after evidence, and what was reverted.
