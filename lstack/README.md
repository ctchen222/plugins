# lstack

`leo-mode` for scpbackend: the agent style, its `leo-agent` delegate, and the scripts it drives.

## Layout

| Path | Runs on | What |
|---|---|---|
| `skills/leo-mode/` | | SKILL.md, worker.md, playbooks, references |
| `skills/leo-mode/scripts/pushcheck` | Mac | CI size limits before a push |
| `skills/leo-mode/scripts/bbpr` | Mac | Read-only Bitbucket PR status, token from Keychain |
| `skills/leo-mode/scripts/worktree-audit.sh` | Mac | Used by the Worktree cleanup playbook |
| `skills/show-me-your-work/`, `figure-it-out/`, `no-comments/`, `interrogate/` | | Copies of the shared skills with scpbackend overrides: trail outside the repo and never committed, base branch `origin/leo`. They replace the shared versions under the same names |
| `agents/leo-agent.md` | | The delegate subagent |
| `docs/harness/claude-code.md` | | Maps the Cursor names in the playbooks to Claude Code |
| `vm/devctl` | VM | Everything that needs `ssh ndev`: tmux, server and npm status, restarts, logs, tests, read-only dev DB queries. The one remote command agents may run |

## Install

```bash
ln -s "$PWD/lstack/skills/leo-mode" ~/.claude/skills/leo-mode
ln -s "$PWD/lstack/agents/leo-agent.md" ~/.claude/agents/leo-agent.md
for s in show-me-your-work figure-it-out no-comments interrogate; do ln -sfn "$PWD/lstack/skills/$s" ~/.claude/skills/$s; done
```

leo-mode also uses the `principle-*`, `architect`, `arena`, `swarm`, `unslop`, `technical-writing`, `why`, `tdd`, and `benchmark-checklist` skills from `~/.claude/skills/`.

By hand, once:

1. devctl on the VM, outside the synced checkout so agents cannot change it:
   ```bash
   ssh ndev 'mkdir -p ~/bin' && scp lstack/vm/devctl ndev:bin/devctl && ssh ndev 'chmod +x ~/bin/devctl && devctl status'
   ```
   If ssh cannot find `devctl`, put `export PATH="$HOME/bin:$PATH"` at the top of the VM's `~/.bashrc`, above the non-interactive guard.
2. In scpbackend, add `"devctl"` to `REMOTE_ALLOWED_HEADS` in `.claude/hooks/pretooluse-guards.py`, and allow `Bash(ssh ndev devctl status)`, `Bash(ssh ndev devctl restart *)`, `Bash(ssh ndev devctl logs *)`, `Bash(ssh ndev devctl test *)` in `.claude/settings.local.json`.
3. Read-only dev DB for `devctl sql`. As root on the VM, once:
   ```sql
   CREATE USER 'claude_ro'@'localhost' IDENTIFIED BY '<password>';
   GRANT SELECT, SHOW VIEW ON scpbackend_leo.* TO 'claude_ro'@'localhost';
   ```
   Then `~/.config/devctl/mysql.cnf` (`chmod 600`):
   ```ini
   [client]
   user=claude_ro
   password=<password>
   database=scpbackend_leo
   ```
   Allow `Bash(ssh ndev devctl sql)` in scpbackend's `.claude/settings.local.json`.
4. Bitbucket token with `read:pullrequest:bitbucket` and `read:repository:bitbucket`: `security add-generic-password -s bbpr -a <atlassian email> -w`.
