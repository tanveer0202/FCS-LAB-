#!/usr/bin/env bash
# Lab 26-28: Hardware Virtualization Guest OS Verification
set -e

lsb_release -a || cat /etc/os-release
pwd && mkdir -p ~/lab && cd ~/lab
echo "Virtualization Lab" > test.txt && cat test.txt
uname -a
free -h
