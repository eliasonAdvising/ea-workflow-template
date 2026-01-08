# /quality - Run Quality Verification

Run quality assurance checks on an implemented feature.

## Usage

```
/quality {feature_name}
```

## Examples

```
/quality user-auth
/quality dashboard-export
/quality payment-integration
```

## Prerequisites

Before running this command:
1. Feature spec must exist at `.claude/specs/{feature_name}/`
2. All tasks in `tasks.md` should be marked complete
3. Implementation should be finished

## Workflow

This command uses `test-strategy-planner` and `code-reviewer` agents to:

### 1. Create Test Strategy

Generate `test-strategy.md` with:
- Test levels (unit, integration, E2E)
- Test cases linked to requirements
- Quality gate targets

### 2. Run Tests and Analyze Coverage

Generate `coverage-analysis.md` with:
- Line, branch, function coverage
- Uncovered code analysis
- Recommendations

### 3. Code Review

Review all changed files for:
- Correctness
- Security vulnerabilities
- Performance issues
- Spec alignment

### 4. Produce Quality Report

Generate `quality-report.md` with:
- Quality gates status
- Test results summary
- Issues found (by severity)
- Recommendations
- Sign-off checklist

## Quality Gates (Defaults)

| Metric | Target |
|--------|--------|
| Line Coverage | ≥80% |
| Branch Coverage | ≥75% |
| All Tests | 100% passing |
| Critical/High Issues | 0 |
| Security Vulnerabilities | 0 critical/high |
| Complexity | ≤10 per function |

## Outputs

After running, check `.claude/specs/{feature_name}/`:

```
├── test-strategy.md      # Test plan
├── coverage-analysis.md  # Coverage report
└── quality-report.md     # Final status
```

## Verdicts

The quality report will have one of:
- **PASS** - All gates met, ready for release
- **NEEDS WORK** - Some issues to address
- **FAIL** - Critical issues found

## After Quality Passes

1. Create a PR for the feature branch
2. Reference the spec in the PR description
3. Link to the GitHub issue (if applicable)
4. Merge to main

## Related Commands

- `/feature {name}` - Create new feature spec
- `/implement {name}` - Execute tasks from spec
- `/spec-status {name}` - Check spec status
