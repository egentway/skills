---
name: root-polkit
description: >-
  Turn root commands through polkit (pkexec) on or off for this session. Your
  password in the desktop's polkit dialog confirms each command, so turn it on
  only while you are at the desktop. Claude Code only.
disable-model-invocation: true
argument-hint: on | off | status
allowed-tools: Bash(${CLAUDE_SKILL_DIR}/scripts/toggle.sh *)
---

!`${CLAUDE_SKILL_DIR}/scripts/toggle.sh ${CLAUDE_SESSION_ID} $0`

The line above is root-polkit's state for this session after the user's command. A PreToolUse hook (`scripts/gate.sh`, registered in the plugin's `hooks/hooks.json`) enforces it: while it is OFF, every Bash command with `pkexec` or `run0` is refused.

While it is ON, run root commands on this machine with `pkexec`. The Bash tool has no terminal, so `sudo` cannot ask for a password. The desktop's polkit agent shows the user a dialog with the exact command, and their password there confirms that one call; every call asks again.

- Say in the message before the call what the dialog will ask, and give the call a long timeout: it waits for the user.
- One root action per call, so the dialog shows what the user approves.
- `pkexec` starts in `/root` with root's PATH and a clean environment: use absolute paths, or `pkexec /bin/sh -c 'cd /some/dir && cmd'`.
- Only for commands that need root. Remote hosts keep their own `sudo` over ssh.

While it is OFF, don't try `pkexec`, `run0` or `sudo` for local root commands: ask the user to turn it on with `/hsl:root-polkit on`, or give them the command to run themselves.

Turning it off is always allowed. When the user says they are leaving the desk or working remotely, run `${CLAUDE_SKILL_DIR}/scripts/toggle.sh ${CLAUDE_SESSION_ID} off`. Never turn it on yourself; the hook refuses that.
