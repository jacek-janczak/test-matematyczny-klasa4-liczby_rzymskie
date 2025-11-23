#!/bin/bash

# 🚀 Automatic deployment to GitHub Pages
# Repository: https://github.com/jacek-janczak/test-matematyczny-klasa4-liczby_rzymskie

echo "======================================"
echo "🚀 Deployment to GitHub Pages"
echo "======================================"
echo ""

# Configuration
GITHUB_USERNAME="jacek-janczak"
REPO_NAME="test-matematyczny-klasa4-liczby_rzymskie"
GITHUB_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed!"
    echo "Install: brew install git"
    exit 1
fi

# Check if file exists
if [ ! -f "test_rzymskie.html" ]; then
    echo "❌ File test_rzymskie.html not found!"
    exit 1
fi

echo "📋 Configuration:"
echo "   GitHub User: $GITHUB_USERNAME"
echo "   Repository: $REPO_NAME"
echo "   File: test_rzymskie.html"
echo ""

# Initialize git if not already initialized
if [ ! -d ".git" ]; then
    echo "1️⃣  Initializing git repository..."
    git init
    echo "   ✓ Git initialized"
else
    echo "1️⃣  Git repository already exists"
fi

# Create .gitignore
echo "2️⃣  Creating .gitignore..."
cat > .gitignore <<EOF
# macOS
.DS_Store
.AppleDouble
.LSOverride

# Backup files
*.bak
*~
EOF
echo "   ✓ .gitignore created"

# Add files
echo "3️⃣  Adding files to git..."
git add test_rzymskie.html README.md .gitignore
echo "   ✓ Files added"

# Check if there are changes to commit
if git diff --cached --quiet; then
    echo "4️⃣  No changes to commit (already up to date)"
else
    echo "4️⃣  Creating commit..."
    git commit -m "🏛️ Deploy: Test - Liczby Rzymskie

- 1200 kombinacji liczb (1-3999)
- 3 poziomy trudności
- System zapisywania wyników
- Responsive design"
    echo "   ✓ Commit created"
fi

# Set main branch
echo "5️⃣  Setting main branch..."
git branch -M main
echo "   ✓ Branch set to main"

# Add remote (if not exists)
if git remote | grep -q "origin"; then
    echo "6️⃣  Remote 'origin' already exists"
    git remote set-url origin $GITHUB_URL
    echo "   ✓ Remote URL updated"
else
    echo "6️⃣  Adding remote repository..."
    git remote add origin $GITHUB_URL
    echo "   ✓ Remote added"
fi

echo ""
echo "======================================"
echo "⚠️  IMPORTANT - NEXT STEPS"
echo "======================================"
echo ""
echo "Before pushing, you need to:"
echo ""
echo "1️⃣  Create repository on GitHub:"
echo "   → Go to: https://github.com/new"
echo "   → Repository name: $REPO_NAME"
echo "   → Description: Test Matematyczny Klasa 4 - Liczby Rzymskie (1-3999)"
echo "   → Public repository"
echo "   → DON'T initialize with README"
echo "   → Click 'Create repository'"
echo ""
echo "2️⃣  Then run this command to push:"
echo "   git push -u origin main"
echo ""
echo "3️⃣  Enable GitHub Pages:"
echo "   → Go to: https://github.com/$GITHUB_USERNAME/$REPO_NAME/settings/pages"
echo "   → Source: Deploy from a branch"
echo "   → Branch: main / (root)"
echo "   → Click 'Save'"
echo ""
echo "======================================"
echo "🌐 Your test will be available at:"
echo "======================================"
echo ""
echo "   https://$GITHUB_USERNAME.github.io/$REPO_NAME/test_rzymskie.html"
echo ""
echo "📋 Share this link with your students!"
echo ""

