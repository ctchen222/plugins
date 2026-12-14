### Opening a PR

Invoked at the end of every other playbook. On scpbackend, opening a PR means pushing. The PRs to `verified/leo` and `verified/leo_sea` open themselves.

Work from a git worktree off trunk (`leo` on scpbackend), and keep unrelated work out of it. Rebase into small, landable commits. Run `/simplify`, then `/pre-push-review`, over the diff before commit.

Before every push on scpbackend: `scripts/pushcheck origin/<branch>` passes the size limits, every `high` from `/pre-push-review` is fixed, and Leo says go.

Release notes come from git notes on `refs/notes/commits` (`django/scripts/cronjobs/release_scpbackend.sh`). Each feature commit gets one line in 繁體中文, `<小幫手或頁面> - <使用者看得到的改變>`, like the existing notes. Draft it, and ask for it in the same message as the go to push. Put it on the feature commit itself: a merge into `leo_sea` carries the same sha, so one note covers both lines.

```bash
git fetch origin refs/notes/commits:refs/notes/commits
git notes add -m "<note>" <feature commit>
git push origin leo                     # both lines: also, from the -sea worktree, git push origin HEAD:leo_sea
git push origin refs/notes/commits
```

A rejected notes push means someone else added notes: fetch again, re-add, push. Never force it. Then confirm each PR with `scripts/bbpr list <branch>`.

Title, and on scpbackend each commit subject: `type(scope): subject`, naming a real symbol when one carries the change. Body: a one-minute briefing under 40 lines with these `##` headings in order, dropping empty ones: `## Why`, `## What changed`, `## Scope`, `## Tradeoffs` (only rejected alternatives a reviewer would otherwise ask about), `## Blast Radius`, `## Verification`.

Stack follow-ups by base branch. Open PRs ready, through the run's PR tool with `draft: false`. Without one, use `gh pr create` without `--draft`, or `origin pr create --status open` when Origin's CLI resolves the repository. Opening a PR does not start a babysit. On scpbackend it does: run **Babysit** in `drive` mode on both PRs.
