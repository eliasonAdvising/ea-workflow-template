# EA Project Setup Plugin

Configure any project for the Eliason Advising AI-friendly development workflow.

## Installation

```bash
# In Claude Code
/plugins install ea-project-setup
```

Or add to `.claude/settings.json`:
```json
{
  "plugins": ["ea-project-setup"]
}
```

## Commands

| Command | Description |
|---------|-------------|
| `/ea-init` | Interactive setup wizard (new or existing projects) |
| `/ea-audit` | Audit project for EA workflow compliance |
| `/ea-setup` | Auto-setup all missing components |
| `/ea-register` | Register project with EA back-office |
| `/ea-sync` | Sync issues and status with EA back-office |

## Quick Start

### New Project

```bash
# Create directory and init
mkdir my-project && cd my-project
git init

# In Claude Code
claude
/ea-init --new
```

### Existing Project

```bash
cd existing-project
claude
/ea-audit          # Check what's missing
/ea-setup          # Auto-fix everything
```

## What Gets Set Up

### Directory Structure

```
project/
├── CLAUDE.md                    # Project context
├── .env.example                 # Environment template
├── .claude/
│   ├── agents/                  # 7 specialized agents
│   ├── skills/                  # EA workflow skill
│   ├── commands/                # 7 workflow commands
│   ├── specs/                   # Feature specifications
│   └── ea-config.json          # Back-office config
├── .github/workflows/
│   ├── claude-code.yml         # Claude Code Action
│   └── notify-testers.yml      # QA notifications
└── docs/
    ├── architecture.md
    ├── changelog.md
    └── project-status.md
```

### Agents Created

| Agent | Purpose |
|-------|---------|
| `spec-product-manager` | Planning - creates requirements, design, tasks |
| `spec-execution-agent` | Implementation - executes tasks with validation |
| `test-strategy-planner` | Testing - coverage planning |
| `code-reviewer` | Quality - code review and security |
| `changelog-agent` | Docs - automated changelog updates |
| `retro-agent` | Learning - session retrospectives |
| `frontend-test-agent` | UI - frontend testing automation |

### Commands Created

| Command | Purpose |
|---------|---------|
| `/feature {name}` | Start spec-driven feature development |
| `/implement {name}` | Execute tasks from approved spec |
| `/quality {name}` | Run quality verification |
| `/spec-status {name}` | Check feature progress |
| `/update-docs` | Update all documentation |
| `/create-issues` | Create GitHub issues from spec |
| `/update-context` | Update CLAUDE.md |

### GitHub Workflows

1. **claude-code.yml**: Triggers Claude Code Action on @claude mentions or `auto-claude` label
2. **notify-testers.yml**: Notifies QA when PRs need testing

### GitHub Labels

- `auto-claude` - Issues for automatic Claude handling
- `needs-testing` - PRs requiring QA
- `priority:critical/high/medium/low` - Priority labels

## EA Back-Office Integration

Register your project to:
- Receive tickets routed from email/SMS/web forms
- Auto-create GitHub issues from tickets
- Sync issue status to centralized dashboard
- Get cross-project summaries

```bash
/ea-register
```

## Configuration

### CLAUDE.md Customization

After setup, customize CLAUDE.md with:
- Project-specific tech stack
- Custom constraints
- Team conventions

### Workflow Customization

Edit agents and commands in `.claude/` to match your workflow.

### Back-Office Config

`.claude/ea-config.json`:
```json
{
  "project_id": "ea-proj-xxx",
  "auto_claude": {
    "enabled": true,
    "priority_threshold": "medium"
  },
  "notifications": {
    "slack_channel": "#my-project"
  }
}
```

## Audit Scoring

Run `/ea-audit` to get compliance score:

| Category | Points |
|----------|--------|
| Repository Setup | 20 |
| Core Configuration | 20 |
| Claude Directory | 20 |
| GitHub Workflows | 15 |
| Documentation | 15 |
| EA Integration | 10 |
| **Total** | **100** |

Grades:
- 90-100: A (Fully Compliant)
- 80-89: B (Minor Issues)
- 70-79: C (Needs Attention)
- <70: D/F (Significant Gaps)

## Prerequisites

- Git installed
- GitHub CLI (`gh`) installed
- Claude Code CLI

## Support

- Issues: https://github.com/eliason-advising/ea-project-setup/issues
- Docs: https://app.eliasonadvising.com/docs
- Dashboard: https://app.eliasonadvising.com
