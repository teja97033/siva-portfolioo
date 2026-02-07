#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  PUSH PORTFOLIO TO GITHUB                                  ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Check if GitHub username is provided
if [ -z "$1" ]; then
    echo "❌ Error: GitHub username required"
    echo ""
    echo "Usage: ./PUSH_TO_GITHUB.sh YOUR_GITHUB_USERNAME"
    echo "Example: ./PUSH_TO_GITHUB.sh teja97033"
    echo ""
    exit 1
fi

GITHUB_USER=$1
REPO_NAME="siva-portfolio"

echo "📝 Setting up git..."
git config user.email "sivateja12466@gmail.com"
git config user.name "Siva Teja Reddy"

echo "📦 Adding files..."
git add .

echo "💾 Creating commit..."
git commit -m "Initial commit: Full-stack portfolio - React + FastAPI + MongoDB"

echo "🔗 Adding remote..."
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo "🚀 Pushing to GitHub..."
git branch -M main
git push -u origin main

echo ""
echo "✅ Done! Your code is now on GitHub!"
echo "📍 Repository: https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""
echo "To download on your computer:"
echo "  git clone https://github.com/$GITHUB_USER/$REPO_NAME.git"
echo ""

