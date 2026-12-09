#!/usr/bin/env bash
# Lab 5-6: Directory-Oriented Commands (pwd, cd, mkdir, rmdir)
set -e

cd ~
pwd
pwd -L
pwd -P
mkdir -pv -m 755 app/build/logs/2026
cd app/build/logs/2026 && pwd
cd .. && pwd
cd - && cd ~
rmdir -pv app/build/logs/2026
