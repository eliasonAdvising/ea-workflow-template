# Project Name

## WHAT: Technical Overview

**Project**: [Description]
**Type**: [web-app|api|library|cli]

### Tech Stack
- **Runtime**:
- **Framework**:
- **Database**:
- **Auth**:
- **Hosting**:

### Project Structure
```
project/
├── src/
├── docs/
├── .claude/
└── .github/
```

## WHY: Project Purpose

[What this project does and why it matters]

## HOW: Development Guidelines

### Spec-Driven Development

Use spec-driven development for features with 3+ tasks:
```
/feature {name}   → Create specs (requirements, design, tasks)
/implement {name} → Execute tasks with approval gates
/quality {name}   → Verify quality (tests, review)
```

Specs live in: `.claude/specs/{feature_name}/`

### Key Agents

| Agent | Purpose |
|-------|---------|
| `spec-product-manager` | Creates requirements, design, tasks |
| `spec-execution-agent` | Implements tasks with validation |
| `test-strategy-planner` | Creates test strategy |
| `code-reviewer` | Reviews code quality |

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
