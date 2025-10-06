#!/usr/bin/env bash
swww-daemon &
swww img $(cat ~/.cache/wal/wal) &
pywalfox start &
pywalfox update &
waybar &
