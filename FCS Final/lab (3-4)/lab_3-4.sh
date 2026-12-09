#!/usr/bin/env bash
# Lab 3-4: Basic Linux OS Commands (Navigation, File Manipulation, Viewing & Lookup)
set -e

pwd
mkdir -p ~/linux_lab/docs && cd ~/linux_lab
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
ls -lah
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
cat -n primary.txt
whereis ls
whatis cat less
cd ~ && rm -rf ~/linux_lab
