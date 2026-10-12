#!/usr/bin/env bash
# The root-polkit skill's switch: toggle.sh SESSION_ID [on|off|status]. One flag file per Claude Code
# session under $XDG_RUNTIME_DIR, so every flag is gone at logout or reboot; gate.sh reads it.
# Problems are printed, not failed on, so the skill still shows the user why.
set -u
sid=${1:-}
action=${2:-status}
flags="${XDG_RUNTIME_DIR:-/tmp/claude-$(id -u)}/claude-root-polkit"
if [[ ! $sid =~ ^[A-Za-z0-9-]+$ ]]; then
    echo "root-polkit: no valid session id ('$sid'), nothing changed"
    exit 0
fi
case $action in
    on) mkdir -p "$flags" && chmod 700 "$flags" && touch "$flags/$sid" ;;
    off) rm -f "$flags/$sid" ;;
    status | "") ;;
    *) echo "root-polkit: unknown action '$action', use on, off or status" ;;
esac
if [[ -e $flags/$sid ]]; then state=ON; else state=OFF; fi
echo "root-polkit is $state for session $sid"
