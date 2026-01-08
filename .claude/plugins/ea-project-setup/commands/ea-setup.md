# /ea-setup - Auto-Setup EA Workflow Components

Automatically set up all missing EA workflow components.

## Usage

```
/ea-setup [options]
```

## Options

```
--all           Set up everything missing
--claude-dir    Set up .claude/ directory only
--workflows     Set up GitHub workflows only
--docs          Set up documentation structure only
--labels        Set up GitHub labels only
--register      Register with EA back-office only
--force         Overwrite existing files
```

## Setup Process

### Step 1: Detect What's Missing

```typescript
const missing = {
  claudeMd: !exists('CLAUDE.md'),
  envExample: !exists('.env.example'),
  claudeDir: !exists('.claude/'),
  agents: !exists('.claude/agents/'),
  skills: !exists('.claude/skills/'),
  commands: !exists('.claude/commands/'),
  specs: !exists('.claude/specs/'),
  workflows: !exists('.github/workflows/claude-code.yml'),
  docs: !exists('docs/'),
  labels: await checkGitHubLabels(),
  registered: await checkBackOfficeRegistration()
};
```

### Step 2: Create Directory Structure

```bash
# Core directories
mkdir -p .claude/{agents,skills/spec-driven-dev,commands,specs,hooks}
mkdir -p .github/workflows
mkdir -p docs/features
```

### Step 3: Create Files from Templates

#### CLAUDE.md Template

```markdown
# {Project Name}

## WHAT: Technical Overview

**Project**: {description}
**Type**: {web-app|api|library|cli}

### Tech Stack
- **Runtime**:
- **Framework**:
- **Database**:
- **Auth**:
- **Hosting**:

### Project Structure
```
{auto-detect from codebase}
```

## WHY: Project Purpose

{To be filled in}

## HOW: Development Guidelines

### Spec-Driven Development

Use spec-driven development for features with 3+ tasks:
```
/feature {name}   → Create specs
/implement {name} → Execute tasks
/quality {name}   → Verify quality
```

### Important Rules

1. **GitHub Issues is source of truth**
2. **Use feature branches**: `feature/{name}`
3. **Reference issues in commits**: `fixes #123`
4. **Never commit .env files**

### Commands

```bash
npm run dev       # Development
npm run build     # Build
npm test          # Test
```

### Reference Docs

- Architecture: docs/architecture.md
- Changelog: docs/changelog.md
- Status: docs/project-status.md
```

#### .env.example Template

```bash
# Database
DATABASE_URL=

# Authentication
AUTH_SECRET=

# API Keys
# Add project-specific keys here

# EA Back-Office (if integrated)
EA_PROJECT_ID=
EA_API_KEY=
```

#### Agents (Copy from plugin templates)

Copy all agent files from:
`plugins/ea-project-setup/templates/agents/`

To:
`.claude/agents/`

#### Skills (Copy from plugin templates)

Copy skill directories from:
`plugins/ea-project-setup/templates/skills/`

To:
`.claude/skills/`

#### Commands (Copy from plugin templates)

Copy command files from:
`plugins/ea-project-setup/templates/commands/`

To:
`.claude/commands/`

#### GitHub Workflows

**claude-code.yml:**
```yaml
name: Claude Code Action

on:
  issue_comment:
    types: [created]
  issues:
    types: [opened, labeled]
  pull_request_review_comment:
    types: [created]

jobs:
  claude:
    if: |
      (github.event_name == 'issue_comment' && contains(github.event.comment.body, '@claude')) ||
      (github.event_name == 'issues' && contains(github.event.issue.labels.*.name, 'auto-claude')) ||
      (github.event_name == 'pull_request_review_comment' && contains(github.event.comment.body, '@claude'))
    runs-on: ubuntu-latest
    permissions:
      contents: write
      pull-requests: write
      issues: write
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - uses: anthropics/claude-code-action@v1
        with:
          anthropic_api_key: ${{ secrets.ANTHROPIC_API_KEY }}
          claude_args: |
            --allowed-tools "Bash(git:*)" Edit Write Read Glob Grep
          trigger_phrase: "@claude"
```

**notify-testers.yml:**
```yaml
name: Notify Testers on PR

on:
  pull_request:
    types: [opened, ready_for_review, labeled]

jobs:
  notify:
    if: contains(github.event.pull_request.labels.*.name, 'needs-testing')
    runs-on: ubuntu-latest
    permissions:
      pull-requests: write
      issues: read
    steps:
      - name: Add testing comment
        uses: actions/github-script@v7
        with:
          script: |
            await github.rest.issues.createComment({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: context.payload.pull_request.number,
              body: '## 🧪 Testing Required\n\nThis PR needs QA testing before merge.'
            });
```

#### Documentation Files

**docs/architecture.md:**
```markdown
# Architecture

## Overview

{Project architecture overview}

## Components

{Key components and their responsibilities}

## Data Flow

{How data flows through the system}

## Infrastructure

{Deployment and infrastructure details}
```

**docs/changelog.md:**
```markdown
# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

### Added
- Initial project setup with EA workflow

### Changed

### Fixed

### Removed
```

**docs/project-status.md:**
```markdown
# Project Status

## Current Milestone

**Milestone**: {current milestone}
**Status**: {in progress|complete}

## Completed

- [ ] {completed items}

## In Progress

- [ ] {current work}

## Up Next

- [ ] {planned items}

## Last Session

**Date**: {date}
**Work Done**: {summary}
**Left Off At**: {where you stopped}
```

### Step 4: Set Up GitHub Labels

```bash
# Create required labels
gh label create "auto-claude" --description "Automatically handled by Claude" --color "7057ff"
gh label create "needs-testing" --description "Requires QA testing" --color "fbca04"
gh label create "priority:critical" --description "Critical priority" --color "b60205"
gh label create "priority:high" --description "High priority" --color "d93f0b"
gh label create "priority:medium" --description "Medium priority" --color "fbca04"
gh label create "priority:low" --description "Low priority" --color "0e8a16"
```

### Step 5: Register with EA Back-Office

```typescript
// POST to EA back-office API
const response = await fetch('https://app.eliasonadvising.com/api/projects', {
  method: 'POST',
  headers: {
    'Authorization': `Bearer ${EA_API_KEY}`,
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    name: projectName,
    github_repo: `${owner}/${repo}`,
    display_name: displayName,
    notification_preferences: {
      slack_channel: slackChannel,
      email: notificationEmail
    }
  })
});
```

### Step 6: Verify Setup

Run `/ea-audit` to verify all components are in place.

## Output

```
🔧 EA Project Setup

Setting up: my-project

[1/6] Creating directory structure... ✅
[2/6] Creating CLAUDE.md... ✅
[3/6] Setting up .claude/ directory... ✅
      - agents/ (7 files) ✅
      - skills/ (1 directory) ✅
      - commands/ (7 files) ✅
      - specs/ ✅
[4/6] Adding GitHub workflows... ✅
      - claude-code.yml ✅
      - notify-testers.yml ✅
[5/6] Creating documentation... ✅
      - docs/architecture.md ✅
      - docs/changelog.md ✅
      - docs/project-status.md ✅
[6/6] Setting up GitHub labels... ✅

⚠️  Manual steps required:
1. Add ANTHROPIC_API_KEY to GitHub Secrets
2. Fill in CLAUDE.md with project details
3. Run /ea-register to connect to EA back-office

🎉 Setup complete! Run /ea-audit to verify.
```
