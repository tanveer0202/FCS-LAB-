#!/usr/bin/env bash
# Lab 17-19: Linux CLI File Management, Viewing & Help Operations
set -e

mkdir -p ~/cli_lab/notes ~/cli_lab/data && cd ~/cli_lab
touch notes/day1.txt notes/day2.txt data/dataset1.csv
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt data/day1_backup.txt
mv notes/day2.txt notes/day2_archived.txt
cat -n notes/day1.txt notes/day2_archived.txt
head -n 2 /etc/passwd
tail -n 2 /etc/passwd
whatis cp ls
cp --help | head -n 5
cd ~ && rm -rf ~/cli_lab
