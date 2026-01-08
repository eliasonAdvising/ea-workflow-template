---
name: ea-workflow
description: Eliason Advising standardized AI-friendly development workflow
---

# EA Development Workflow

A comprehensive, AI-friendly development workflow designed for consistency across all Eliason Advising projects.

## Overview

The EA workflow provides:
- **Spec-driven development** for quality features
- **GitHub Issues as source of truth** for tracking
- **Claude Code Action** for autonomous issue resolution
- **Centralized back-office** for cross-project management
- **Standardized structure** for AI assistance

## Core Principles

### 1. GitHub-Centric

```
All work flows through GitHub:

Ticket → GitHub Issue → Branch → PR → Merge
   ↑                                    │
   └────────── Claude Code Action ──────┘
```

### 2. Spec-First Development

For features with 3+ tasks:
```
Requirements → Design → Tasks → Implementation → Quality
     ↓            ↓        ↓           ↓            ↓
requirements.md design.md tasks.md   Code      quality-report.md
```

### 3. AI-Augmented

- Claude Code Action handles routine issues automatically
- Spec-driven workflow enables AI to understand context
- Standardized structure makes AI assistance more effective

## Workflow Commands

| Command | Phase | Description |
|---------|-------|-------------|
| `/feature {name}` | Planning | Create requirements, design, tasks |
| `/implement {name}` | Building | Execute tasks with approval gates |
| `/quality {name}` | Verification | Test, review, validate |
| `/spec-status {name}` | Tracking | Check feature progress |

## Agents

| Agent | Purpose | When to Use |
|-------|---------|-------------|
| `spec-product-manager` | Planning | New features, requirements gathering |
| `spec-execution-agent` | Building | Task-by-task implementation |
| `test-strategy-planner` | Testing | Coverage planning, test creation |
| `code-reviewer` | Review | Code quality, security review |
| `changelog-agent` | Docs | Update changelog after features |
| `retro-agent` | Learning | Post-session improvements |

## Project Structure

```
project/
├── CLAUDE.md              # Project context (under 200 lines)
├── .env.example           # Environment template
├── .claude/
│   ├── agents/            # AI agents
│   ├── skills/            # Skill modules
│   ├── commands/          # Slash commands
│   ├── specs/             # Feature specifications
│   │   └── {feature}/
│   │       ├── requirements.md
│   │       ├── design.md
│   │       ├── tasks.md
│   │       └── quality-report.md
│   ├── hooks/             # Automation hooks
│   └── ea-config.json     # EA back-office config
├── .github/
│   └── workflows/
│       ├── claude-code.yml     # Claude Code Action
│       └── notify-testers.yml  # QA notifications
└── docs/
    ├── architecture.md    # System design
    ├── changelog.md       # Version history
    ├── project-status.md  # Current state
    └── features/          # Feature documentation
```

## Issue Labels

Required labels for EA workflow:

| Label | Purpose | Auto-Action |
|-------|---------|-------------|
| `auto-claude` | Routine issues | Triggers Claude Code Action |
| `needs-testing` | QA required | Triggers tester notification |
| `priority:critical` | Urgent | Immediate alert |
| `priority:high` | Important | Alert + escalation |
| `priority:medium` | Normal | Standard queue |
| `priority:low` | Minor | Auto-claude eligible |

## Back-Office Integration

When registered with EA back-office:

### Incoming Tickets
```
Email/SMS/Form → EA Intake → AI Classify → GitHub Issue
                                              ↓
                              auto-claude? → @claude tag
                              high priority? → Alert
```

### Outgoing Updates
```
Issue closed → EA sync → Dashboard update
PR merged → Weekly summary → Client notification
```

## Best Practices

### CLAUDE.md Guidelines

DO:
- Keep under 200 lines (60 is ideal)
- Link to detailed docs
- Include project structure
- List key commands
- Add important constraints

DON'T:
- Include full code examples
- Duplicate documentation
- Add task-specific info
- Include stale information

### Spec-Driven Development

**When to use full spec workflow:**
- New features (3+ tasks)
- Architectural changes
- Multi-file modifications
- High-risk changes

**When to skip:**
- Single-line fixes
- Typo corrections
- Small, obvious changes

### Issue-Based Development

1. Create issue for every significant task
2. Use descriptive titles
3. Add acceptance criteria
4. Label appropriately
5. Reference in commits: `fixes #123`

### Multi-Agent Development

For parallel work:
```bash
# Create worktrees
git worktree add ../feature-1 -b feature/feature-1
git worktree add ../feature-2 -b feature/feature-2

# Launch separate Claude instances
cd ../feature-1 && claude
cd ../feature-2 && claude

# Merge when complete
git checkout main
git merge feature/feature-1
git merge feature/feature-2
```

## Model Selection

| Task Type | Recommended Model | Why |
|-----------|-------------------|-----|
| Planning, Architecture | Opus | Better reasoning |
| Implementation | Sonnet | Balanced performance |
| Simple fixes | Haiku | Fast, efficient |

## Quality Gates

Default gates for `/quality`:

| Metric | Target |
|--------|--------|
| Line Coverage | ≥80% |
| Branch Coverage | ≥75% |
| All Tests | 100% passing |
| Critical Issues | 0 |
| Security Vulnerabilities | 0 critical/high |

## Quick Reference

### Start New Feature
```bash
/feature user-authentication
# Creates specs in .claude/specs/user-authentication/
```

### Implement Feature
```bash
/implement user-authentication
# Executes tasks one-by-one with approval
```

### Check Progress
```bash
/spec-status user-authentication
```

### Run Quality Checks
```bash
/quality user-authentication
```

### Update After Session
```bash
/update-docs
/update-context
```

## Troubleshooting

### Claude not triggering on issues
1. Check workflow file exists
2. Verify ANTHROPIC_API_KEY secret
3. Check trigger conditions

### Issues not routing correctly
1. Verify labels on issue
2. Check EA registration
3. Review routing rules

### Quality checks failing
1. Review test coverage
2. Check for lint errors
3. Run typecheck

## Getting Help

- Documentation: docs/
- EA Dashboard: app.eliasonadvising.com
- Audit: /ea-audit
- Full setup: /ea-setup
