# /spec-status - Check Feature Spec Status

Check the status of a feature specification and its implementation progress.

## Usage

```
/spec-status {feature_name}
/spec-status --all
```

## Examples

```
/spec-status user-auth       # Status of specific feature
/spec-status --all           # Status of all features
```

## Output

For a specific feature:

```
## Feature: {feature_name}

### Spec Status
| Document | Status |
|----------|--------|
| requirements.md | ✅ Approved / ⏳ Pending / ❌ Missing |
| design.md | ✅ Approved / ⏳ Pending / ❌ Missing |
| tasks.md | ✅ Approved / ⏳ Pending / ❌ Missing |

### Implementation Progress
| Task | Status |
|------|--------|
| Task 1: {title} | ✅ Complete / 🔄 In Progress / ⏳ Pending / ❌ Blocked |
| Task 2: {title} | ... |

Progress: X/Y tasks complete (Z%)

### Quality Status
| Document | Status |
|----------|--------|
| test-strategy.md | ✅ Complete / ❌ Missing |
| coverage-analysis.md | ✅ Complete / ❌ Missing |
| quality-report.md | ✅ PASS / ⚠️ NEEDS WORK / ❌ FAIL / ❌ Missing |

### Next Action
{What should be done next}
```

## For All Features

```
## All Features

| Feature | Spec | Implementation | Quality |
|---------|------|----------------|---------|
| user-auth | ✅ | 5/8 (62%) | ⏳ |
| dashboard | ✅ | 3/3 (100%) | ✅ PASS |
| payments | ⏳ | - | - |
```

## Status Meanings

### Spec Status
- ✅ Approved - Document exists and has been approved
- ⏳ Pending - Document exists but needs approval
- ❌ Missing - Document does not exist

### Implementation Status
- ✅ Complete - Task finished and validated
- 🔄 In Progress - Currently being worked on
- ⏳ Pending - Not started
- ❌ Blocked - Cannot proceed (see notes)

### Quality Status
- ✅ PASS - All quality gates met
- ⚠️ NEEDS WORK - Some issues to address
- ❌ FAIL - Critical issues found
- ❌ Missing - Quality check not run

## Related Commands

- `/feature {name}` - Create new feature spec
- `/implement {name}` - Execute tasks from spec
- `/quality {name}` - Run quality verification
