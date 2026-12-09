#!/usr/bin/env bash
# Lab 29-30: Linux System Performance Monitoring (top, vmstat, iostat, free)
set -e

top -b -n 1 | head -n 12
vmstat 1 2
if command -v iostat >/dev/null 2>&1; then
    iostat -d
else
    echo "iostat not installed (install via: sudo apt install sysstat)"
fi
free -h
