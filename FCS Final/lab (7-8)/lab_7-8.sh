#!/usr/bin/env bash
# Lab 7-8: Basic & User Status Commands
set -e

whoami && id -un && tty
who -H || true
uname -a
uptime -p && hostname -I
date +"%Y-%m-%d %H:%M:%S"
cal 11 2026
free -h
help -d cd
