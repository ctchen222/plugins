# lstack

`leo-mode` for scpbackend: the agent style, its `leo-agent` delegate, and the scripts it drives.

## Layout

| Path | Runs on | What |
|---|---|---|
| `skills/leo-mode/` | | SKILL.md, worker.md, playbooks, references |
| `skills/leo-mode/scripts/pushcheck` | Mac | CI size limits before a push |
| `skills/leo-mode/scripts/bbpr` | Mac | Read-only Bitbucket PR status, token from Keychain |
| `skills/leo-mode/scripts/worktree-audit.sh` | Mac | Used by the Worktree cleanup playbook |
| `skills/show-me-your-work/`, `figure-it-out/`, `no-comments/`, `interrogate/`, `swarm/`, `arena/`, `why/`, `benchmark-checklist/`, `technical-writing/` | | Copies of the shared skills with scpbackend overrides: trail outside the repo and never committed, base branch `origin/leo`. They replace the shared versions under the same names |
| `agents/leo-agent.md` | | The delegate subagent |
| `docs/harness/claude-code.md` | | Maps the Cursor names in the playbooks to Claude Code |
| `vm/devctl` | VM | Everything that needs `ssh ndev`: tmux, server and npm status, restarts, logs, tests, read-only dev DB queries. The one remote command agents may run |

## Install

```bash
ln -s "$PWD/lstack/skills/leo-mode" ~/.claude/skills/leo-mode
ln -s "$PWD/lstack/agents/leo-agent.md" ~/.claude/agents/leo-agent.md
for s in show-me-your-work figure-it-out no-comments interrogate swarm arena why benchmark-checklist technical-writing; do ln -sfn "$PWD/lstack/skills/$s" ~/.claude/skills/$s; done
# shared skills link the adapter as ../../docs/harness/claude-code.md, which resolves under ~/.claude
mkdir -p ~/.claude/docs/harness && ln -sfn "$PWD/lstack/docs/harness/claude-code.md" ~/.claude/docs/harness/claude-code.md
```

leo-mode also uses the `principle-*`, `architect`, `unslop`, `tdd`, and `ketchup` skills from `~/.claude/skills/`.

By hand, once:

1. devctl on the VM, outside the synced checkouts so agents cannot change it, then the one-time setup for two lines (SEA checkout at `~/projects/scpbackend_sea` on `leo_sea`, its `node_modules`, a read-only DB user for each line's DB in `~/.config/devctl/mysql.cnf` and `mysql_sea.cnf`, and the old tmux session `0` stopped). Rerunning is safe:
   ```bash
   ssh ndev 'mkdir -p ~/bin' && scp lstack/vm/devctl ndev:bin/devctl && ssh ndev 'chmod +x ~/bin/devctl' && ssh ndev 'bash -s' < lstack/vm/setup-lines.sh
   ```
   If ssh cannot find `devctl`, put `export PATH="$HOME/bin:$PATH"` at the top of the VM's `~/.bashrc`, above the non-interactive guard. Then `devctl start tw` and `devctl start sea`.
2. The ndev guard, in `~/.claude/settings.json` so it also covers sessions in worktrees: a `PreToolUse` hook on `Bash` running `python3 <plugins>/lstack/hooks/ndev-guard.py`. It blocks every ssh, scp, sftp, rsync or sshfs to ndev except `ssh ndev devctl <verb>`, `ssh -O check|exit ndev` and `ssh ndev true`. In scpbackend's `.claude/settings.local.json`, allow the devctl verbs you want without a prompt, such as `Bash(ssh ndev devctl status *)`, `Bash(ssh ndev devctl logs *)`, `Bash(ssh ndev devctl test *)`, `Bash(ssh ndev devctl sql *)`.
3. Bitbucket token with `read:pullrequest:bitbucket` and `read:repository:bitbucket`: `security add-generic-password -s bbpr -a <atlassian email> -w`.
