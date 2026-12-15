#!/usr/bin/env python3
"""PreToolUse hook for Bash: the only remote access to ndev is `ssh ndev devctl <verb>`.

Allowed: `ssh ndev devctl <verb> [plain args]`, `ssh -O check|exit ndev`, `ssh ndev true`.
Blocked: any other ssh/scp/sftp/rsync/sshfs that names ndev, its IP or port, or a host
from a variable, including when nested inside a quoted string (bash -c "...").
"""
import json
import re
import shlex
import sys

REMOTE = {"ssh", "scp", "sftp", "rsync", "sshfs"}
VERBS = {"status", "restart", "logs", "test", "sql", "seed-revert", "seed",
         "unseed", "seeds", "env", "start", "reset", "help"}
NDEV = re.compile(r"ndev|13\.125\.3\.253|8272|\$|`")
PLAIN = re.compile(r"^[A-Za-z0-9_.:-]+$")


def is_op(tok):
    return bool(tok) and set(tok) <= set(";&|<>()")


SAFE_OPT = re.compile(r"^(ConnectTimeout=[0-9]+|BatchMode=yes)$")


def allowed(args):
    while len(args) >= 2 and args[0] == "-o" and SAFE_OPT.match(args[1]):
        args = args[2:]
    if args[:2] == ["ndev", "devctl"]:
        return len(args) >= 3 and args[2] in VERBS and all(PLAIN.match(a) for a in args[3:])
    return args in (["-O", "check", "ndev"], ["-O", "exit", "ndev"], ["ndev", "true"])


HEREDOC = re.compile(r"<<-?[ \t]*(['\"]?)(\w+)\1[^\n]*\n.*?^[ \t]*\2[ \t]*$", re.S | re.M)


def strip_heredocs(command):
    return HEREDOC.sub(lambda m: m.group(0).split("\n", 1)[0], command)


def check(command, depth=0):
    if depth > 3:
        return "command nests too deeply to check"
    command = strip_heredocs(command)
    lexer = shlex.shlex(command, posix=True, punctuation_chars=True)
    lexer.whitespace_split = True
    try:
        tokens = list(lexer)
    except ValueError:
        tokens = command.split()
    for i, tok in enumerate(tokens):
        nested = i > 0 and (tokens[i - 1] in ("-c", "eval") or tokens[i - 1].endswith("sh"))
        if nested and any(c.isspace() for c in tok):
            reason = check(tok, depth + 1)
            if reason:
                return reason
        if tok.rsplit("/", 1)[-1] not in REMOTE:
            continue
        args = []
        rest = tokens[i + 1:]
        for j, nxt in enumerate(rest):
            if nxt.rsplit("/", 1)[-1] in REMOTE or is_op(nxt):
                break
            if nxt.isdigit() and j + 1 < len(rest) and is_op(rest[j + 1]):
                break
            args.append(nxt)
        if any(NDEV.search(a) for a in args) and not (tok.endswith("ssh") and allowed(args)):
            return f"`{' '.join([tok] + args)[:120]}`"
    return None


def main():
    data = json.load(sys.stdin)
    command = (data.get("tool_input") or {}).get("command") or ""
    reason = check(command)
    if reason:
        print(
            f"Blocked {reason}: remote access to ndev is `ssh ndev devctl <verb>` only "
            "(see `ssh ndev devctl help`). Anything else is a command Leo runs himself.",
            file=sys.stderr,
        )
        sys.exit(2)


if __name__ == "__main__":
    main()
