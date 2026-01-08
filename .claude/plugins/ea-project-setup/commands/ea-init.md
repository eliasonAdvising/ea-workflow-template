# /ea-init - Initialize Project for EA Workflow

Initialize or audit a project for the Eliason Advising AI-friendly development workflow.

## Usage

```
/ea-init [--new | --existing | --auto]
```

## Options

- `--new` - New project setup (full wizard)
- `--existing` - Audit existing project and add missing components
- `--auto` - Auto-detect and set up without prompts

## What This Command Does

### 1. Project Detection

First, detect the project state:

```
Check for:
- [ ] .git directory exists
- [ ] package.json exists
- [ ] CLAUDE.md exists
- [ ] .claude/ directory exists
- [ ] .github/workflows/ exists
- [ ] GitHub remote configured
```

### 2. Interactive Mode (Default)

Ask the user:

```
🔍 EA Project Setup

I detected this is a [NEW/EXISTING] project.

Current status:
✅ Git initialized
✅ package.json found
❌ CLAUDE.md missing
❌ .claude/ directory missing
❌ GitHub workflows missing
❌ Not registered with EA back-office

Would you like me to:
1. Set up everything automatically
2. Walk through setup step-by-step
3. Just show me what's missing (audit only)
4. Exit

Choice: _
```

### 3. Setup Components

Based on user choice, set up missing components:

#### A. Git & GitHub Setup
```bash
# If no git
git init

# If no remote
"Please create a GitHub repo and provide the URL, or I can create one:"
gh repo create [name] --private --source=. --push
```

#### B. Core Files
Create if missing:
- `CLAUDE.md` - Project context (from template)
- `.env.example` - Environment template
- `.gitignore` - Standard ignores

#### C. Claude Directory Structure
```
.claude/
├── agents/
│   ├── spec-product-manager.md
│   ├── spec-execution-agent.md
│   ├── test-strategy-planner.md
│   ├── code-reviewer.md
│   ├── changelog-agent.md
│   ├── retro-agent.md
│   └── frontend-test-agent.md
├── skills/
│   └── spec-driven-dev/
│       └── SKILL.md
├── commands/
│   ├── feature.md
│   ├── implement.md
│   ├── quality.md
│   ├── spec-status.md
│   ├── update-docs.md
│   ├── create-issues.md
│   └── update-context.md
├── specs/
│   └── .gitkeep
├── hooks/
│   └── post-task.sh
└── settings.json
```

#### D. GitHub Workflows
```
.github/workflows/
├── claude-code.yml      # Claude Code Action
└── notify-testers.yml   # QA notifications
```

#### E. Documentation Structure
```
docs/
├── architecture.md
├── changelog.md
├── project-status.md
└── features/
    └── .gitkeep
```

#### F. Back-Office Registration
```
Register project with EA back-office:
- Project name
- GitHub repo URL
- Primary contact
- Notification preferences
```

### 4. Post-Setup Verification

Run verification:
```
✅ Git repository initialized
✅ GitHub remote configured
✅ CLAUDE.md created
✅ .claude/ directory structure complete
✅ GitHub workflows added
✅ Documentation structure created
✅ Project registered with EA back-office

🎉 Project is ready for EA workflow!

Next steps:
1. Fill in CLAUDE.md with project-specific details
2. Create your project-spec.md
3. Run /feature {name} to start your first feature
```

## Templates Used

This command uses templates from:
`plugins/ea-project-setup/templates/`

## Integration

After setup, this project will:
- Receive tickets routed from EA back-office
- Trigger Claude Code Action on @claude or auto-claude labels
- Send QA notifications when PRs need testing
- Appear in EA dashboard for cross-project management
