#!/bin/bash
# EA Project Setup Plugin - Post Install Script
# This runs after the plugin is installed

echo "================================================"
echo "  EA Project Setup Plugin Installed!"
echo "================================================"
echo ""
echo "Available commands:"
echo "  /ea-init     - Interactive setup wizard"
echo "  /ea-audit    - Audit project compliance"
echo "  /ea-setup    - Auto-setup missing components"
echo "  /ea-register - Register with EA back-office"
echo "  /ea-sync     - Sync with EA back-office"
echo ""
echo "Quick start:"
echo "  1. Run /ea-init to set up your project"
echo "  2. Or run /ea-audit to check existing setup"
echo ""
echo "For more info: https://github.com/eliason-advising/ea-project-setup"
echo ""

# Check prerequisites
echo "Checking prerequisites..."

# Check for gh CLI
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI (gh) installed"
else
    echo "⚠️  GitHub CLI (gh) not found"
    echo "   Install: brew install gh"
fi

# Check for git
if command -v git &> /dev/null; then
    echo "✅ Git installed"
else
    echo "❌ Git not found - required for EA workflow"
fi

# Check if in git repo
if git rev-parse --git-dir > /dev/null 2>&1; then
    echo "✅ In a git repository"
else
    echo "ℹ️  Not in a git repository"
    echo "   Run 'git init' or navigate to a repo"
fi

echo ""
echo "Run /ea-init to get started!"
