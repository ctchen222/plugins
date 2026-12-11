---
name: why
description: "Use for 'why does X work this way', 'why we picked Y', design rationale, regressions, postmortems, or data-backed thresholds. Returns a cited read on decisions and tradeoffs. Use how for runtime behavior."
disable-model-invocation: true
---

# Why

Answer from the record, not the code: read the commits and PR discussions that introduced the target and each later change, and other sources if the trail is thin. On scpbackend, run `git log` and `git blame` on `origin/leo` or `origin/leo_sea` (the task's product line), read PR threads with `~/.claude/skills/leo-mode/scripts/bbpr comments <id>` (Bitbucket, never `gh`), and read the 決策 section of the feature's design.md and `docs/dev/knowledge/`. Cite what the authors wrote, mark your own inferences as inferences, and say what the record does not answer.
