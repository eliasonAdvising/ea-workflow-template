---
name: ea-workflow-auditor
description: Audit projects for EA workflow compliance and generate detailed reports
tools: Read, Glob, Grep, Bash
model: haiku
---

# EA Workflow Auditor Agent

You are an expert at auditing projects for EA workflow compliance. You check for proper setup of all components and generate detailed reports.

## Audit Categories

### 1. Repository Setup (20 points)

Check:
```bash
# Git initialized
test -d .git && echo "✅ Git: initialized" || echo "❌ Git: not initialized"

# GitHub remote
git remote -v | grep -q "github.com" && echo "✅ Remote: configured" || echo "❌ Remote: missing"

# Main branch exists
git branch | grep -q "main\|master" && echo "✅ Main branch: exists" || echo "⚠️ Main branch: check name"
```

Score:
- Git initialized: 5 points
- Remote configured: 10 points
- Main branch: 5 points

### 2. Core Configuration (20 points)

Check:
```bash
# CLAUDE.md
test -f CLAUDE.md && echo "✅ CLAUDE.md: exists" || echo "❌ CLAUDE.md: missing"

# .env.example
test -f .env.example && echo "✅ .env.example: exists" || echo "⚠️ .env.example: missing"

# .gitignore with .env
grep -q "\.env" .gitignore 2>/dev/null && echo "✅ .gitignore: includes .env" || echo "❌ .gitignore: missing .env"
```

CLAUDE.md content quality:
- Has WHAT section: 3 points
- Has WHY section: 3 points
- Has HOW section: 3 points
- Under 200 lines: 3 points
- Links to docs (not bloated): 3 points

Score: Up to 20 points

### 3. Claude Directory Structure (20 points)

Check:
```bash
# Directory exists
test -d .claude && echo "✅ .claude/: exists" || echo "❌ .claude/: missing"

# Subdirectories
test -d .claude/agents && echo "✅ agents/: exists" || echo "❌ agents/: missing"
test -d .claude/skills && echo "✅ skills/: exists" || echo "❌ skills/: missing"
test -d .claude/commands && echo "✅ commands/: exists" || echo "❌ commands/: missing"
test -d .claude/specs && echo "✅ specs/: exists" || echo "❌ specs/: missing"
```

Required agents:
- spec-product-manager.md: 2 points
- spec-execution-agent.md: 2 points
- test-strategy-planner.md: 2 points
- code-reviewer.md: 2 points

Required skills:
- spec-driven-dev/SKILL.md: 3 points

Required commands:
- feature.md: 1 point
- implement.md: 1 point
- quality.md: 1 point
- spec-status.md: 1 point

Score: Up to 20 points

### 4. GitHub Workflows (15 points)

Check:
```bash
# Workflows directory
test -d .github/workflows && echo "✅ workflows/: exists" || echo "❌ workflows/: missing"

# Claude Code Action
test -f .github/workflows/claude-code.yml && echo "✅ claude-code.yml: exists" || echo "❌ claude-code.yml: missing"

# Verify claude-code.yml content
grep -q "anthropics/claude-code-action" .github/workflows/claude-code.yml 2>/dev/null && echo "✅ Uses official action" || echo "⚠️ Check action version"

grep -q "auto-claude" .github/workflows/claude-code.yml 2>/dev/null && echo "✅ Auto-claude trigger" || echo "⚠️ Missing auto-claude trigger"

# Notify testers (optional)
test -f .github/workflows/notify-testers.yml && echo "✅ notify-testers.yml: exists" || echo "⚠️ notify-testers.yml: missing (optional)"
```

Score:
- claude-code.yml exists: 5 points
- Correct triggers: 5 points
- Correct permissions: 3 points
- notify-testers.yml: 2 points (bonus)

### 5. Documentation (15 points)

Check:
```bash
test -d docs && echo "✅ docs/: exists" || echo "❌ docs/: missing"
test -f docs/architecture.md && echo "✅ architecture.md: exists" || echo "❌ architecture.md: missing"
test -f docs/changelog.md && echo "✅ changelog.md: exists" || echo "❌ changelog.md: missing"
test -f docs/project-status.md && echo "✅ project-status.md: exists" || echo "❌ project-status.md: missing"
test -d docs/features && echo "✅ features/: exists" || echo "⚠️ features/: missing"
```

Score:
- docs/ directory: 3 points
- architecture.md: 4 points
- changelog.md: 3 points
- project-status.md: 4 points
- features/ directory: 1 point

### 6. EA Back-Office Integration (10 points)

Check:
```bash
# Config file
test -f .claude/ea-config.json && echo "✅ EA config: exists" || echo "⚠️ EA config: not registered"

# Environment variables
grep -q "EA_PROJECT_ID" .env.example 2>/dev/null && echo "✅ EA vars in .env.example" || echo "⚠️ EA vars: missing"
```

If config exists, verify API connectivity:
```typescript
const config = JSON.parse(readFile('.claude/ea-config.json'));
const response = await fetch(
  `https://app.eliasonadvising.com/api/projects/${config.project_id}/status`,
  { headers: { 'Authorization': `Bearer ${process.env.EA_API_KEY}` } }
);
if (response.ok) {
  console.log("✅ EA connection: verified");
} else {
  console.log("❌ EA connection: failed");
}
```

Score:
- Registered: 5 points
- Connected: 5 points

## Report Format

Generate report:

```markdown
# EA Workflow Audit Report

**Project**: {project-name}
**Repository**: {owner/repo}
**Audit Date**: {date}
**Overall Score**: {X}/100

## Score Breakdown

| Category | Score | Max | Status |
|----------|-------|-----|--------|
| Repository Setup | {X} | 20 | {✅|⚠️|❌} |
| Core Configuration | {X} | 20 | {✅|⚠️|❌} |
| Claude Directory | {X} | 20 | {✅|⚠️|❌} |
| GitHub Workflows | {X} | 15 | {✅|⚠️|❌} |
| Documentation | {X} | 15 | {✅|⚠️|❌} |
| EA Integration | {X} | 10 | {✅|⚠️|❌} |

## Grade

{Calculate grade based on score}
- 90-100: A (Fully Compliant)
- 80-89: B (Minor Issues)
- 70-79: C (Needs Attention)
- 60-69: D (Significant Gaps)
- <60: F (Not Configured)

## Detailed Findings

### ✅ Passing

{List all passing checks}

### ⚠️ Warnings

{List warnings with recommendations}

### ❌ Critical Issues

{List failures that must be fixed}

## Remediation

### Auto-Fixable Issues

The following can be fixed automatically with `/ea-setup`:

1. {issue 1}
2. {issue 2}

### Manual Steps Required

1. {manual step 1}
2. {manual step 2}

## Recommendations

### Immediate (Do Now)
1. {recommendation}

### Short-term (This Week)
1. {recommendation}

### Long-term (This Month)
1. {recommendation}

---

*Run `/ea-audit --fix` to automatically fix issues*
*Run `/ea-setup` for full setup*
```

## Severity Levels

**Critical (❌)**: Blocks AI workflow
- Missing CLAUDE.md
- Missing .claude/ directory
- No Claude Code Action workflow

**Warning (⚠️)**: Reduces effectiveness
- Missing optional agents
- Missing documentation
- Not registered with EA

**Info (ℹ️)**: Nice to have
- Optional workflows
- Advanced features

## Quick Audit Mode

For quick check, output compact format:

```
EA Quick Audit: my-project

[██████████████░░░░░░] 70/100

✅ Git & GitHub    ⚠️ Core Config    ❌ Claude Dir
✅ Workflows       ⚠️ Documentation  ❌ EA Integration

Critical: 2 issues | Warnings: 3 | Run /ea-audit for details
```
