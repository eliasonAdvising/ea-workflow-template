# /ea-audit - Audit Project EA Workflow Compliance

Audit an existing project and report on EA workflow compliance.

## Usage

```
/ea-audit [--fix] [--verbose]
```

## Options

- `--fix` - Automatically fix issues found
- `--verbose` - Show detailed information for each check

## Audit Checklist

### 1. Repository Setup

```
□ Git initialized
□ GitHub remote configured
□ Main branch protected (recommended)
□ Branch naming convention documented
```

### 2. Core Configuration Files

```
□ CLAUDE.md exists
  □ Contains WHAT section (technical overview)
  □ Contains WHY section (project purpose)
  □ Contains HOW section (development guidelines)
  □ Links to detailed docs (not bloated)
  □ Under 200 lines

□ .env.example exists
  □ All required variables documented
  □ No actual secrets in example

□ .gitignore exists
  □ Includes .env
  □ Includes node_modules (if applicable)
  □ Includes .claude/specs/ work files (optional)
```

### 3. Claude Directory Structure

```
□ .claude/ directory exists

  □ agents/ directory
    □ spec-product-manager.md
    □ spec-execution-agent.md
    □ test-strategy-planner.md
    □ code-reviewer.md
    □ changelog-agent.md (optional)
    □ retro-agent.md (optional)
    □ frontend-test-agent.md (optional)

  □ skills/ directory
    □ spec-driven-dev/SKILL.md

  □ commands/ directory
    □ feature.md
    □ implement.md
    □ quality.md
    □ spec-status.md
    □ update-docs.md (optional)
    □ create-issues.md (optional)

  □ specs/ directory exists

  □ settings.json exists (optional)
    □ Permissions configured
    □ Hooks configured
```

### 4. GitHub Workflows

```
□ .github/workflows/ directory exists

□ claude-code.yml exists
  □ Triggers on issue_comment
  □ Triggers on issues (labeled)
  □ Has correct permissions
  □ Uses anthropics/claude-code-action@v1
  □ ANTHROPIC_API_KEY secret referenced

□ notify-testers.yml exists (optional)
  □ Triggers on pull_request
  □ Filters for needs-testing label
```

### 5. Documentation

```
□ docs/ directory exists
  □ architecture.md exists
  □ changelog.md exists
  □ project-status.md exists
  □ features/ directory exists
```

### 6. EA Back-Office Integration

```
□ Project registered with EA back-office
□ GitHub repo linked
□ Notification preferences configured
□ Labels configured for auto-claude routing
```

### 7. GitHub Labels

```
□ Required labels exist:
  □ auto-claude
  □ needs-testing
  □ priority:critical
  □ priority:high
  □ priority:medium
  □ priority:low
  □ bug
  □ enhancement
  □ documentation
```

## Output Format

```markdown
# EA Workflow Audit Report

**Project**: {project-name}
**Date**: {date}
**Overall Score**: {X}/100

## Summary

| Category | Status | Score |
|----------|--------|-------|
| Repository Setup | ✅ Pass | 20/20 |
| Core Config | ⚠️ Partial | 15/20 |
| Claude Directory | ❌ Fail | 5/20 |
| GitHub Workflows | ✅ Pass | 15/15 |
| Documentation | ⚠️ Partial | 10/15 |
| Back-Office | ❌ Missing | 0/10 |

## Issues Found

### Critical (Must Fix)

1. **Missing CLAUDE.md**
   - Impact: Claude has no project context
   - Fix: Run `/ea-setup` or create manually

2. **Claude Code Action not configured**
   - Impact: @claude mentions won't trigger
   - Fix: Add .github/workflows/claude-code.yml

### Recommended

3. **Missing changelog-agent**
   - Impact: Manual changelog updates required
   - Fix: Add .claude/agents/changelog-agent.md

### Optional

4. **No GitHub labels configured**
   - Impact: Manual labeling required
   - Fix: Run `/ea-setup --labels`

## Auto-Fix Available

Run `/ea-audit --fix` to automatically fix {X} issues.

Cannot auto-fix:
- Back-office registration (requires API key)
- GitHub secrets (requires manual setup)
```

## Integration with /ea-setup

If `--fix` is passed, this command will:
1. Generate the audit report
2. Call `/ea-setup` with list of missing components
3. Re-run audit to verify fixes
4. Report final status
