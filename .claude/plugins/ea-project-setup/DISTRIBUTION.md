# EA Project Setup - Distribution Guide

How to package and distribute the EA workflow system for use across projects.

---

## Option 1: GitHub Template Repository (Simplest)

Create a template repository that contains all the setup files.

### Step 1: Create the Template Repo

```bash
# Create new repo
mkdir ea-workflow-template && cd ea-workflow-template
git init

# Copy the plugin structure as the template
cp -r /path/to/ea-app/.claude .
cp -r /path/to/ea-app/.github .
cp /path/to/ea-app/CLAUDE.md ./CLAUDE.md.example
mkdir -p docs

# Create template docs
touch docs/architecture.md
touch docs/changelog.md
touch docs/project-status.md
```

### Step 2: Create Setup Script

Create `setup.sh` in the template repo:

```bash
#!/bin/bash
# EA Workflow Setup Script
# Run this in your project root

echo "🚀 EA Workflow Setup"
echo "===================="

# Check if in git repo
if [ ! -d ".git" ]; then
    echo "Initializing git..."
    git init
fi

# Copy directories
echo "📁 Setting up directories..."
cp -r .claude-template/.claude . 2>/dev/null || mkdir -p .claude/{agents,skills,commands,specs}
cp -r .github-template/.github . 2>/dev/null || mkdir -p .github/workflows

# Copy files
echo "📄 Copying configuration files..."
[ ! -f "CLAUDE.md" ] && cp CLAUDE.md.example CLAUDE.md

# Create docs structure
mkdir -p docs/features
[ ! -f "docs/architecture.md" ] && echo "# Architecture\n\n## Overview\n\nTODO: Document architecture" > docs/architecture.md
[ ! -f "docs/changelog.md" ] && echo "# Changelog\n\n## [Unreleased]\n\n### Added\n- Initial EA workflow setup" > docs/changelog.md
[ ! -f "docs/project-status.md" ] && echo "# Project Status\n\n## Current Milestone\n\nTODO: Define milestones" > docs/project-status.md

# Setup GitHub labels (if gh CLI available)
if command -v gh &> /dev/null; then
    echo "🏷️  Setting up GitHub labels..."
    gh label create "auto-claude" --color "7057ff" --description "Auto-handled by Claude" 2>/dev/null || true
    gh label create "needs-testing" --color "fbca04" --description "Requires QA testing" 2>/dev/null || true
    gh label create "priority:critical" --color "b60205" 2>/dev/null || true
    gh label create "priority:high" --color "d93f0b" 2>/dev/null || true
    gh label create "priority:medium" --color "fbca04" 2>/dev/null || true
    gh label create "priority:low" --color "0e8a16" 2>/dev/null || true
fi

echo ""
echo "✅ EA Workflow setup complete!"
echo ""
echo "Next steps:"
echo "1. Update CLAUDE.md with your project details"
echo "2. Add ANTHROPIC_API_KEY to GitHub Secrets"
echo "3. Run /ea-audit in Claude Code to verify"
```

### Step 3: Mark as Template on GitHub

1. Go to repo Settings
2. Check "Template repository"
3. Now users can click "Use this template" to create new projects

### Usage

**For new projects:**
```bash
# Use GitHub's "Use this template" button
# OR
gh repo create my-project --template eliason-advising/ea-workflow-template
```

**For existing projects:**
```bash
# Clone template and copy files
git clone https://github.com/eliason-advising/ea-workflow-template /tmp/ea-template
cp -r /tmp/ea-template/.claude ./
cp -r /tmp/ea-template/.github ./
cp -r /tmp/ea-template/docs ./
# Customize CLAUDE.md
```

---

## Option 2: NPM Package (For Node.js Projects)

Create an npm package with a CLI for setup.

### Package Structure

```
ea-workflow-cli/
├── package.json
├── bin/
│   └── ea-workflow.js      # CLI entry point
├── lib/
│   ├── init.js             # Initialize project
│   ├── audit.js            # Audit compliance
│   ├── setup.js            # Auto-setup
│   └── templates/          # All template files
└── templates/
    ├── claude/
    │   ├── agents/
    │   ├── skills/
    │   └── commands/
    ├── github/
    │   └── workflows/
    └── docs/
```

### package.json

```json
{
  "name": "@eliason-advising/ea-workflow",
  "version": "1.0.0",
  "description": "EA AI-friendly development workflow setup",
  "bin": {
    "ea-workflow": "./bin/ea-workflow.js"
  },
  "files": [
    "bin",
    "lib",
    "templates"
  ],
  "keywords": ["claude", "ai", "workflow", "development"],
  "author": "Eliason Advising",
  "license": "MIT"
}
```

### CLI (bin/ea-workflow.js)

```javascript
#!/usr/bin/env node

const { program } = require('commander');
const init = require('../lib/init');
const audit = require('../lib/audit');
const setup = require('../lib/setup');

program
  .name('ea-workflow')
  .description('EA AI-friendly development workflow')
  .version('1.0.0');

program
  .command('init')
  .description('Initialize EA workflow (interactive)')
  .option('--new', 'New project setup')
  .option('--existing', 'Existing project setup')
  .action(init);

program
  .command('audit')
  .description('Audit project compliance')
  .option('--fix', 'Auto-fix issues')
  .option('--json', 'Output as JSON')
  .action(audit);

program
  .command('setup')
  .description('Auto-setup all components')
  .option('--force', 'Overwrite existing files')
  .action(setup);

program.parse();
```

### lib/setup.js

```javascript
const fs = require('fs-extra');
const path = require('path');

const TEMPLATES_DIR = path.join(__dirname, '..', 'templates');

async function setup(options) {
  console.log('🚀 EA Workflow Setup\n');

  const cwd = process.cwd();

  // Create directories
  const dirs = [
    '.claude/agents',
    '.claude/skills/spec-driven-dev',
    '.claude/commands',
    '.claude/specs',
    '.claude/hooks',
    '.github/workflows',
    'docs/features'
  ];

  for (const dir of dirs) {
    await fs.ensureDir(path.join(cwd, dir));
    console.log(`📁 Created ${dir}`);
  }

  // Copy template files
  const copies = [
    { src: 'claude/agents', dest: '.claude/agents' },
    { src: 'claude/skills', dest: '.claude/skills' },
    { src: 'claude/commands', dest: '.claude/commands' },
    { src: 'github/workflows', dest: '.github/workflows' },
    { src: 'docs', dest: 'docs' }
  ];

  for (const { src, dest } of copies) {
    const srcPath = path.join(TEMPLATES_DIR, src);
    const destPath = path.join(cwd, dest);

    if (await fs.pathExists(srcPath)) {
      await fs.copy(srcPath, destPath, { overwrite: options.force });
      console.log(`📄 Copied ${src} → ${dest}`);
    }
  }

  // Create CLAUDE.md if not exists
  if (!await fs.pathExists(path.join(cwd, 'CLAUDE.md')) || options.force) {
    const template = await fs.readFile(
      path.join(TEMPLATES_DIR, 'CLAUDE.md.template'),
      'utf8'
    );
    await fs.writeFile(path.join(cwd, 'CLAUDE.md'), template);
    console.log('📄 Created CLAUDE.md');
  }

  console.log('\n✅ Setup complete!');
  console.log('\nNext steps:');
  console.log('1. Update CLAUDE.md with your project details');
  console.log('2. Add ANTHROPIC_API_KEY to GitHub Secrets');
  console.log('3. Run ea-workflow audit to verify');
}

module.exports = setup;
```

### Usage

```bash
# Install globally
npm install -g @eliason-advising/ea-workflow

# Or use npx
npx @eliason-advising/ea-workflow init

# Commands
ea-workflow init          # Interactive setup
ea-workflow audit         # Check compliance
ea-workflow audit --fix   # Auto-fix issues
ea-workflow setup         # Full setup
```

---

## Option 3: Claude Code Plugin Registry

If Claude Code has a plugin registry, publish there.

### Plugin Structure (Already Created)

The plugin structure at `.claude/plugins/ea-project-setup/` is ready:

```
ea-project-setup/
├── plugin.json           # Plugin manifest
├── README.md
├── commands/             # /ea-* commands
├── agents/               # Specialized agents
├── skills/               # Workflow skills
├── templates/            # File templates
└── scripts/              # Setup scripts
```

### Publishing

```bash
# If Claude Code has a registry
claude plugins publish ea-project-setup

# Or host on GitHub and install via URL
claude plugins install github:eliason-advising/ea-project-setup
```

### Installation in Projects

```bash
# In Claude Code
/plugins install ea-project-setup

# Then run
/ea-init
```

---

## Option 4: GitHub Action (For CI/CD Setup)

Create a GitHub Action that sets up the workflow.

### .github/actions/ea-workflow-setup/action.yml

```yaml
name: 'EA Workflow Setup'
description: 'Set up EA AI-friendly development workflow'
author: 'Eliason Advising'

inputs:
  anthropic-api-key:
    description: 'Anthropic API key for Claude Code Action'
    required: false
  setup-labels:
    description: 'Create GitHub labels'
    default: 'true'

runs:
  using: 'composite'
  steps:
    - name: Setup directories
      shell: bash
      run: |
        mkdir -p .claude/{agents,skills/spec-driven-dev,commands,specs,hooks}
        mkdir -p .github/workflows
        mkdir -p docs/features

    - name: Download templates
      shell: bash
      run: |
        # Download from release or raw GitHub
        curl -sL https://github.com/eliason-advising/ea-workflow-template/archive/main.tar.gz | tar xz
        cp -r ea-workflow-template-main/.claude/* .claude/
        cp -r ea-workflow-template-main/.github/workflows/* .github/workflows/
        cp -r ea-workflow-template-main/docs/* docs/
        rm -rf ea-workflow-template-main

    - name: Setup labels
      if: inputs.setup-labels == 'true'
      shell: bash
      env:
        GH_TOKEN: ${{ github.token }}
      run: |
        gh label create "auto-claude" --color "7057ff" || true
        gh label create "needs-testing" --color "fbca04" || true
        gh label create "priority:critical" --color "b60205" || true
        gh label create "priority:high" --color "d93f0b" || true
        gh label create "priority:medium" --color "fbca04" || true
        gh label create "priority:low" --color "0e8a16" || true
```

### Usage in Projects

```yaml
# .github/workflows/setup.yml
name: Setup EA Workflow

on:
  workflow_dispatch:

jobs:
  setup:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: eliason-advising/ea-workflow-setup@v1
        with:
          setup-labels: true

      - name: Commit changes
        run: |
          git config user.name "github-actions"
          git config user.email "github-actions@github.com"
          git add .
          git commit -m "chore: setup EA workflow"
          git push
```

---

## Option 5: Degit / Tiged (Quick Copy)

Use degit for quick project scaffolding.

### Setup

```bash
# Install degit
npm install -g degit

# Use to copy template
degit eliason-advising/ea-workflow-template my-project
cd my-project
```

### For Existing Projects

```bash
# Copy just the .claude directory
degit eliason-advising/ea-workflow-template/.claude .claude

# Copy workflows
degit eliason-advising/ea-workflow-template/.github .github
```

---

## Recommended Approach

For Eliason Advising, I recommend a **hybrid approach**:

### 1. GitHub Template Repository
- Primary method for new projects
- Contains all files ready to use
- One-click "Use this template"

### 2. NPM CLI Package
- For existing projects
- Easy to run: `npx @eliason-advising/ea-workflow setup`
- Can audit and fix compliance

### 3. Claude Code Plugin
- Distributed with your projects
- Enables /ea-* commands in Claude Code
- Best developer experience

### Setup Steps

```bash
# 1. Create template repo
gh repo create eliason-advising/ea-workflow-template --public --template

# 2. Publish npm package
cd ea-workflow-cli
npm publish --access public

# 3. Reference plugin in projects
# Add to each project's .claude/plugins/ or install from registry
```

---

## Quick Export Commands

To export the current setup for distribution:

```bash
# Export plugin as tarball
cd /path/to/ea-app/.claude/plugins
tar -czvf ea-project-setup.tar.gz ea-project-setup/

# Create standalone template repo
mkdir -p /tmp/ea-workflow-template
cp -r .claude /tmp/ea-workflow-template/
cp -r .github /tmp/ea-workflow-template/
cp CLAUDE.md /tmp/ea-workflow-template/CLAUDE.md.example
cp -r docs /tmp/ea-workflow-template/
cd /tmp/ea-workflow-template
git init
git add .
git commit -m "Initial EA workflow template"
gh repo create eliason-advising/ea-workflow-template --source=. --public --push
```
