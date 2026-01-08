# /implement - Execute Feature Tasks

Execute implementation tasks from an approved feature spec.

## Usage

```
/implement {feature_name} [--task N]
```

## Examples

```
/implement user-auth              # Start from task 1
/implement user-auth --task 3     # Resume from task 3
/implement dashboard-export       # Implement dashboard export feature
```

## Prerequisites

Before running this command:
1. Feature spec must exist at `.claude/specs/{feature_name}/`
2. `requirements.md` must be approved
3. `design.md` must be approved
4. `tasks.md` must be approved

## Workflow

This command uses the `spec-execution-agent` to:

1. **Load the spec files:**
   - requirements.md
   - design.md
   - tasks.md

2. **For each task:**
   - Announce the task objective
   - Validate against requirements/design
   - Implement the code changes
   - Run validation criteria
   - Report completion status
   - **Wait for user approval** before next task

3. **Track progress** in tasks.md:
   - `[ ]` - Not started
   - `[~]` - In progress
   - `[x]` - Complete
   - `[!]` - Blocked

## Process

For each task:

```
## Task N: {Title}
Objective: {objective}
Files: {files to modify}

[Implementation happens here]

Task N Complete
- Changes: {files changed}
- Validation: {validation results}
- Ready for next task: Yes/No
```

## Handling Blockers

If a task is blocked:
1. The agent documents the blocker
2. Presents options for resolution
3. Waits for user guidance
4. Updates spec if needed (with approval)

## After Completion

When all tasks are complete:
1. Summary of all changes
2. List of files modified
3. Any deviations noted
4. Recommendation for quality review

Run `/quality {feature_name}` to verify the implementation.

## Related Commands

- `/feature {name}` - Create new feature spec
- `/quality {name}` - Run quality verification
- `/spec-status {name}` - Check spec status
