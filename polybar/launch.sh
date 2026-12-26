#!/usr/bin/env bash

# Quit any running bar over IPC, then wait for it to exit before starting a new one.
polybar-msg cmd quit >/dev/null 2>&1
for _ in {1..10}; do
  pgrep -u "$UID" -x polybar >/dev/null || break
  sleep 0.2
done
pkill -u "$UID" -x polybar 2>/dev/null || true

polybar toph >>"${XDG_RUNTIME_DIR:-/tmp}/polybar.log" 2>&1 &
