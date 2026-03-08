#!/bin/bash

repo=$(basename "$PWD")

echo "Project folder detected: $repo"

read -p "Make repository public or private? (public/private): " visibility

if [ "$visibility" != "private" ]; then
    visibility="public"
fi

# README
if [ ! -f README.md ]; then
    echo "# $repo" > README.md
    echo "" >> README.md
    echo "Project created on $(date)" >> README.md
    echo "README.md created."
fi

# .gitignore
if [ ! -f .gitignore ]; then
cat <<EOF > .gitignore
.DS_Store
Thumbs.db
*.log
node_modules/
__pycache__/
*.pyc
.env
dist/
build/
EOF
echo ".gitignore created."
fi

# Git init
if [ ! -d ".git" ]; then
    git init
fi

git branch -M main

git add .

read -p "Enter commit message: " commit_msg

if [ -z "$commit_msg" ]; then
    commit_msg="Initial commit"
fi

git commit -m "$commit_msg"

echo ""
echo "Create the repository on GitHub first."
echo "Then paste the repo URL below."

read -p "GitHub repo URL: " repo_url

git remote add origin "$repo_url"

git push -u origin main
