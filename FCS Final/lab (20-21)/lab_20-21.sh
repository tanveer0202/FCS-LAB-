#!/usr/bin/env bash
# Lab 20-21: Synchronizing Local & Remote GitHub Repositories
# Note: Replace REPO_URL with an empty GitHub repository URL before pushing.
set -e

REPO_URL="${1:-https://github.com/manveerse26/github-sync-demo.git}"

rm -rf ~/github-sync-demo && mkdir -p ~/github-sync-demo && cd ~/github-sync-demo
git init && git branch -M main
echo "# GitHub Synchronization Lab" > README.md
git add . && git commit -m "Initial project setup"
git remote add origin "$REPO_URL"
git remote -v

echo "Ready to sync with $REPO_URL:"
echo "  git push -u origin main"
echo "  git clone $REPO_URL ~/cloned_project"
echo "  git pull origin main"
