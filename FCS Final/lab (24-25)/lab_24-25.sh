#!/usr/bin/env bash
# Lab 24-25: Cloud-Based Virtual Machine Linux Operations
set -e

pwd && ls
mkdir -p ~/cloudlab && cd ~/cloudlab
echo "Cloud Computing Lab" > test.txt && cat test.txt
whoami
free -h
df -h / /home
uname -a
