#!/bin/bash
# EA Workflow Setup Script
# Run this in your project root to set up EA workflow

set -e

echo "🚀 EA Workflow Setup"
echo "===================="
echo ""

# Check if in git repo
if [ ! -d ".git" ]; then
    echo "📁 Initializing git..."
    git init
fi

# Create directories if they don't exist
echo "📁 Creating directory structure..."
mkdir -p .claude/{agents,skills/spec-driven-dev,commands,specs,hooks}
mkdir -p .github/workflows
mkdir -p docs/features

echo "✅ Directories created"

# Setup GitHub labels (if gh CLI available and in a repo with remote)
if command -v gh &> /dev/null && git remote -v | grep -q "github.com"; then
    echo ""
    echo "🏷️  Setting up GitHub labels..."
    gh label create "auto-claude" --color "7057ff" --description "Auto-handled by Claude" 2>/dev/null && echo "  Created: auto-claude" || echo "  Exists: auto-claude"
    gh label create "needs-testing" --color "fbca04" --description "Requires QA testing" 2>/dev/null && echo "  Created: needs-testing" || echo "  Exists: needs-testing"
    gh label create "priority:critical" --color "b60205" --description "Critical priority" 2>/dev/null && echo "  Created: priority:critical" || echo "  Exists: priority:critical"
    gh label create "priority:high" --color "d93f0b" --description "High priority" 2>/dev/null && echo "  Created: priority:high" || echo "  Exists: priority:high"
    gh label create "priority:medium" --color "fbca04" --description "Medium priority" 2>/dev/null && echo "  Created: priority:medium" || echo "  Exists: priority:medium"
    gh label create "priority:low" --color "0e8a16" --description "Low priority" 2>/dev/null && echo "  Created: priority:low" || echo "  Exists: priority:low"
fi

echo ""
echo "✅ EA Workflow setup complete!"
echo ""
echo "📋 Next steps:"
echo "   1. Update CLAUDE.md with your project details"
echo "   2. Add ANTHROPIC_API_KEY to GitHub Secrets"
echo "   3. Create your first feature: /feature my-feature"
echo ""
echo "📚 Documentation:"
echo "   - Workflow guide: .claude/skills/spec-driven-dev/SKILL.md"
echo "   - Plugin docs: .claude/plugins/ea-project-setup/README.md"
echo ""
