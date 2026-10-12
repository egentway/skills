#!/usr/bin/env bash
# PreToolUse hook on Bash for the root-polkit skill (registered in the plugin's hooks/hooks.json).
# Refuses pkexec and run0 in any session where the user has not run /hsl:root-polkit on: their
# polkit dialog appears on the desktop, which the user may not be at (a session reached from
# elsewhere through a terminal multiplexer). Also refuses commands that touch the per-session
# flags, except turning one off: only the user's /hsl:root-polkit turns them on.
set -u
input=$(cat)
cmd=$(jq -r '.tool_input.command // ""' <<<"$input")
sid=$(jq -r '.session_id // ""' <<<"$input")
flags="${XDG_RUNTIME_DIR:-/tmp/claude-$(id -u)}/claude-root-polkit"

deny() {
    jq -n --arg r "$1" '{hookSpecificOutput: {hookEventName: "PreToolUse",
        permissionDecision: "deny", permissionDecisionReason: $r}}'
    exit 0
}

off_re='^[^[:space:]]*root-polkit/scripts/toggle\.sh [A-Za-z0-9-]+ off$'
if [[ $cmd == *claude-root-polkit* || $cmd == *root-polkit/scripts/toggle.sh* ]]; then
    [[ $cmd =~ $off_re ]] && exit 0
    deny "Only the user turns root-polkit on, with /hsl:root-polkit on. Claude may only turn it off."
fi

root_re='(^|[^[:alnum:]_-])(pkexec|run0)([^[:alnum:]_-]|$)'
if [[ $cmd =~ $root_re ]]; then
    [[ -n $sid && -e $flags/$sid ]] && exit 0
    deny "root-polkit is off in this session, so pkexec and run0 are refused: their polkit dialog appears on the desktop, which the user may not be at. Ask the user to run /hsl:root-polkit on, or give them the command to run themselves."
fi
exit 0
