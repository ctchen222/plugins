### Dev config

**You own the change and the proof it took. Leo owns the decision.** Only on the dev sites' admin (`leo.jambolive.tv/admin/`, `leo2.jambolive.tv/admin/`). Never in production.

1. Open the page in Chrome. A redirect to `/admin/login/` stops for Leo to sign in.
2. Find each field Leo means. Scroll to it, highlight it, and take a screenshot. Name its visible label, its section, and the page URL. If Leo asked where, not to change, stop here and reply.
3. Read the current values. Write each planned change as `label: old → new` and ask once.
4. On a yes, set the fields, save, and reload the page to read the values back.
5. Load the page on the site that the setting affects and confirm the change shows.
6. Record each change with its old value in `~/.claude/leo-runs/<slug>/dev-config.tsv`. Put the old values back before the final reply unless Leo says keep.

**Reply:** each field with its label, section and URL, `old → new`, the screenshot paths, the on-site proof, and what is left to revert.
