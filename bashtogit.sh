#!/bin/bash

REPO_URL=$1

if [ -z "$REPO_URL" ]; then
    read -p "Enter GitHub repo URL: " REPO_URL
fi

git init
git branch -M main

if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin "$REPO_URL"
else
    git remote add origin "$REPO_URL"
fi

if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
    git add .
    git commit --allow-empty -m "Initial commit"
fi

git push -u origin main
