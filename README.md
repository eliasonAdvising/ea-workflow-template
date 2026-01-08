# EA Workflow Template

AI-friendly development workflow template by Eliason Advising.

## Quick Start

### New Project

```bash
# Use this template on GitHub, or:
gh repo create my-project --template eliason-advising/ea-workflow-template
cd my-project
./setup.sh
```

### Existing Project

```bash
# Clone template files
git clone https://github.com/eliason-advising/ea-workflow-template /tmp/ea-template
cp -r /tmp/ea-template/.claude ./
cp -r /tmp/ea-template/.github ./
cp -r /tmp/ea-template/docs ./
./setup.sh
```

## What's Included

### Directory Structure

```
.claude/
├── agents/           # 7 specialized AI agents
├── skills/           # EA workflow skill
├── commands/         # 7 workflow commands
├── specs/            # Feature specifications
├── hooks/            # Automation hooks
└── plugins/          # EA setup plugin

.github/workflows/
├── claude-code.yml   # Claude Code Action
└── notify-testers.yml # QA notifications

docs/
├── architecture.md
├── changelog.md
├── project-status.md
└── features/
```

### Commands

| Command | Description |
|---------|-------------|
| `/feature {name}` | Start spec-driven feature |
| `/implement {name}` | Execute tasks |
| `/quality {name}` | Verify quality |
| `/ea-audit` | Check compliance |

### Agents

- `spec-product-manager` - Planning
- `spec-execution-agent` - Implementation
- `test-strategy-planner` - Testing
- `code-reviewer` - Quality
- `changelog-agent` - Documentation
- `retro-agent` - Learning
- `frontend-test-agent` - UI testing

## Setup GitHub Secrets

Add to your repo's Settings > Secrets:

- `ANTHROPIC_API_KEY` - For Claude Code Action

## Documentation

- [EA Workflow Guide](.claude/skills/spec-driven-dev/SKILL.md)
- [Plugin Documentation](.claude/plugins/ea-project-setup/README.md)

## License

MIT - Eliason Advising
