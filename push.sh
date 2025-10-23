#!/bin/bash

# Set your commit message
COMMIT_MSG=${1:-"Update changes"}

# Add all changes
git add .

# Commit with message
git commit -m "$COMMIT_MSG"

# Push to origin/master
git push origin main

git branch

git branch -M main

git push -u origin main
