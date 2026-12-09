#!/usr/bin/env bash
# Lab 14-16: Fundamental Local Git Version Control Operations
set -e

rm -rf ~/git_demo && mkdir -p ~/git_demo && cd ~/git_demo
git init
git branch -M main
git config user.name "Manveer Singh"
git config user.email "manveer26cse@gmail.com"

echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status
git add .
git commit -m "Initial commit: Add README.md and app.js"

echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "Update README with lab summary"
git log --oneline --stat
