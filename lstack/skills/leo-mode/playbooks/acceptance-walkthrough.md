### Acceptance walkthrough

**You own proof a reviewer can watch. Every acceptance criterion shows on the site, before the change and after it.** Use it when Leo asks for a demo, a guide, a GIF or screenshots, and as Feature step 5's proof when a criterion needs data the dev DB lacks.

Needs `ffmpeg` and `poppler` on the Mac (`brew install ffmpeg poppler`).

1. List the criteria from design.md, each with the data it needs on the site.
2. Seed what is missing. Per criterion, write the revert first (`devctl seed-revert <name>`), then the seed (`devctl seed <name>`). Seeds create new rows marked `seed:<name>` and reverts delete only those. A criterion that needs an existing row changed asks Leo first. Settings on the dev admin go through **Dev config**.
3. Before. In the feature's own mutagen session, `git stash` the change, flush, and record each criterion on the site with **gif_creator**. Then `git stash pop` and flush.
4. After. Record each criterion again with the change.
5. Guide. Write an HTML page, one section per criterion with its before and after, and print it to PDF with headless Chrome. Keep both in `~/.claude/leo-runs/<slug>/walkthrough/`.
6. Clean up. `devctl unseed` each seed and revert the dev config. `devctl seeds` must list none.

**Reply:** a table of criteria with before and after evidence paths, the PDF path, and what was reverted.
