#!/usr/bin/env bash
swww img $(cat ~/.cache/wal/wal) -t wipe &
pywalfox update &
pkill waybar
sleep 0.5
waybar &
