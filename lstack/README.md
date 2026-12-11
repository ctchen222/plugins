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

1. devctl on the VM, outside the synced checkout so agents cannot change it:
   ```bash
   ssh ndev 'mkdir -p ~/bin' && scp lstack/vm/devctl ndev:bin/devctl && ssh ndev 'chmod +x ~/bin/devctl && devctl status'
   ```
   If ssh cannot find `devctl`, put `export PATH="$HOME/bin:$PATH"` at the top of the VM's `~/.bashrc`, above the non-interactive guard.
2. In scpbackend, add `"devctl"` to `REMOTE_ALLOWED_HEADS` in `.claude/hooks/pretooluse-guards.py`, and allow `Bash(ssh ndev devctl status)`, `Bash(ssh ndev devctl restart *)`, `Bash(ssh ndev devctl logs *)`, `Bash(ssh ndev devctl test *)` in `.claude/settings.local.json`.
3. Read-only dev DB for `devctl sql`. The root credentials are already in the VM's `~/venvs/scpbackend/bin/postactivate_leo`, so one remote script creates a SELECT-only user with a random password and writes `~/.config/devctl/mysql.cnf` (`chmod 600`). Neither password is printed:
   ```bash
   ssh ndev 'bash -s' <<'SH'
   set -euo pipefail
   set -a; . ~/venvs/scpbackend/bin/postactivate_leo >/dev/null 2>&1; set +a
   umask 077; rootcnf=$(mktemp); trap 'rm -f "$rootcnf"' EXIT
   printf '[client]\nhost=%s\nuser=%s\npassword=%s\n' "$DATABASE_HOST" "$DATABASE_USER" "$DATABASE_PASSWORD" > "$rootcnf"
   pw=$(openssl rand -hex 16)
   mysql --defaults-extra-file="$rootcnf" -e "CREATE USER IF NOT EXISTS 'claude_ro'@'localhost' IDENTIFIED BY '$pw'; ALTER USER 'claude_ro'@'localhost' IDENTIFIED BY '$pw'; GRANT SELECT, SHOW VIEW ON \`$DATABASE_NAME\`.* TO 'claude_ro'@'localhost';"
   mkdir -p ~/.config/devctl
   printf '[client]\nhost=%s\nuser=claude_ro\npassword=%s\ndatabase=%s\n' "$DATABASE_HOST" "$pw" "$DATABASE_NAME" > ~/.config/devctl/mysql.cnf
   SH
   ```
   Allow `Bash(ssh ndev devctl sql)` in scpbackend's `.claude/settings.local.json`.
4. Bitbucket token with `read:pullrequest:bitbucket` and `read:repository:bitbucket`: `security add-generic-password -s bbpr -a <atlassian email> -w`.
