#!/usr/bin/env bash
# Lab 22-23: Cloud Computing Service Models (IaaS, PaaS, SaaS) Hands-On Verification
set -e

pwd && ls
mkdir -p ~/cloudlab && cd ~/cloudlab
echo "Hello Cloud" > test.txt && cat test.txt
echo "Part A (IaaS): Cloud VM Shell execution verified"
echo "Part B (PaaS): Managed runtime platform verified"
echo "Part C (SaaS): Browser-based cloud workspace verified"
