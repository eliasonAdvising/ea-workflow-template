# /feature - Start New Feature with Spec-Driven Development

Start a new feature using the spec-driven development workflow.

## Usage

```
/feature {feature_name} [description]
```

## Examples

```
/feature user-auth Add user authentication with OAuth
/feature dashboard-export Export functionality for dashboard data
/feature payment-integration Stripe payment processing
```

## Workflow

This command initiates the three-phase spec-driven development process:

### Phase 1: Planning (You are here)

1. **Create spec directory:** `.claude/specs/{feature_name}/`

2. **Use the `spec-product-manager` agent** to create:
   - `requirements.md` - User stories, acceptance criteria (EARS format)
   - `design.md` - Architecture, components, data flow
   - `tasks.md` - Granular implementation tasks

3. **Get user approval** after each document

### Phase 2: Implementation

After specs are approved, use `/implement {feature_name}` to begin implementation.

### Phase 3: Quality

After implementation, use `/quality {feature_name}` to run quality checks.

## Process

When this command runs:

1. Create the spec directory if it doesn't exist
2. Load context about the current codebase
3. Ask clarifying questions about the feature
4. Create requirements.md and present for approval
5. Create design.md and present for approval
6. Create tasks.md and present for approval

## Tips

- Be specific about what the feature should do
- Mention any constraints (tech stack, patterns to follow)
- Reference existing similar features if applicable
- Include the GitHub issue number if this came from an issue

## Related Commands

- `/implement {name}` - Execute tasks from spec
- `/quality {name}` - Run quality verification
- `/spec-status {name}` - Check spec status
