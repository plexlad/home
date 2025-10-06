#!/usr/bin/env bash
swww img $(cat ~/.cache/wal/wal) -t wipe &
pywalfox update &
