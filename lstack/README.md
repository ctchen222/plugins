# lstack

`leo-mode` for scpbackend: the agent style, its `leo-agent` delegate, and the scripts it drives.

## Layout

| Path | Runs on | What |
|---|---|---|
| `skills/leo-mode/` | | SKILL.md, worker.md, playbooks, references |
| `skills/leo-mode/scripts/pushcheck` | Mac | CI size limits before a push |
| `skills/leo-mode/scripts/bbpr` | Mac | Read-only Bitbucket PR status, token from Keychain |
| `skills/leo-mode/scripts/worktree-audit.sh` | Mac | Used by the Worktree cleanup playbook |
| `agents/leo-agent.md` | | The delegate subagent |
| `docs/harness/claude-code.md` | | Maps the Cursor names in the playbooks to Claude Code |
| `vm/devctl` | VM | Everything that needs `ssh ndev`: tmux, server and npm status, restarts, logs, tests. The one remote command agents may run |

## Install

```bash
ln -s "$PWD/lstack/skills/leo-mode" ~/.claude/skills/leo-mode
ln -s "$PWD/lstack/agents/leo-agent.md" ~/.claude/agents/leo-agent.md
```

leo-mode also uses the `principle-*`, `architect`, `arena`, `swarm`, `interrogate`, `unslop`, `technical-writing`, `no-comments`, `show-me-your-work`, and `figure-it-out` skills from `~/.claude/skills/`.

By hand, once:

1. devctl on the VM, outside the synced checkout so agents cannot change it:
   ```bash
   ssh ndev 'mkdir -p ~/bin' && scp lstack/vm/devctl ndev:bin/devctl && ssh ndev 'chmod +x ~/bin/devctl && devctl status'
   ```
   If ssh cannot find `devctl`, put `export PATH="$HOME/bin:$PATH"` at the top of the VM's `~/.bashrc`, above the non-interactive guard.
2. In scpbackend, add `"devctl"` to `REMOTE_ALLOWED_HEADS` in `.claude/hooks/pretooluse-guards.py`, and allow `Bash(ssh ndev devctl status)`, `Bash(ssh ndev devctl restart *)`, `Bash(ssh ndev devctl logs *)`, `Bash(ssh ndev devctl test *)` in `.claude/settings.local.json`.
3. Mutagen defaults, in `~/.mutagen.yml`, so every session gets them:
   ```yaml
   sync:
     defaults:
       mode: "one-way-safe"
       ignore:
         vcs: true
         paths:
           - "node_modules"
           - ".git"
           - ".vscode"
           - "__pycache__"
           - "**/migrations/[0-9]*.py"   # VM-only, from leo_migrations
   ```
   Sessions also need `--label=target=ndev`, so one `mutagen sync pause --label-selector target=ndev` stops them all.
4. Bitbucket token with `read:pullrequest:bitbucket` and `read:repository:bitbucket`: `security add-generic-password -s bbpr -a <atlassian email> -w`.
