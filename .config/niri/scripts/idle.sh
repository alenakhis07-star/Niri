#!/usr/bin/env bash

PROCESS="swayidle"
START_CMD=(
    swayidle -w
    timeout 300 'swaylock -f'
    timeout 420 'niri msg action power-off-monitors'
    resume 'niri msg action power-on-monitors'
    timeout 600 'systemctl suspend'
)

case "${1:-}" in
    start)
        pgrep -x "$PROCESS" >/dev/null && exit 0
        "${START_CMD[@]}" >/dev/null 2>&1 &
        ;;
    status)
        sleep 0.2
        if pgrep -x "$PROCESS" >/dev/null; then
            echo '{"text":"󱫗","class":"active","tooltip":"Idle: on\nClick: off | RMB: lock"}'
        else
            echo '{"text":"󱫗","class":"notactive","tooltip":"Idle: off\nClick: on | RMB: lock"}'
        fi
        ;;
    toggle)
        if pgrep -x "$PROCESS" >/dev/null; then
            pkill -x "$PROCESS"
        else
            "${START_CMD[@]}" >/dev/null 2>&1 &
        fi
        ;;
    *)
        echo "Usage: $0 {start|status|toggle}"
        exit 1
        ;;
esac
