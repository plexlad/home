#!/usr/bin/env bash
LOCKFILE="/tmp/hyprland-theme.lock"

swww img $(cat ~/.cache/wal/wal) -t wipe &
pywalfox update &
pkill waybar
sleep 0.5

if [ -f "$LOCKFILE" ]; then
  exit 0
fi

touch "$LOCKFILE"
trap "rm -f $LOCKFILE" EXIT

waybar &
