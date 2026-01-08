---
name: spec-driven-dev
description: Complete spec-driven development workflow for planning, implementing, and verifying features
---

# Spec-Driven Development

A systematic approach to feature development that catches errors early through comprehensive planning and verification.

## The Error Cascade Model

```
Bad Research  →  Bad Plan  →  Bad Code
     ↓              ↓           ↓
   10x cost      100x cost   1000x cost
```

**Implication:** Catch errors EARLY. Review specs more than code.

## Human Leverage Points

| Review Point | Leverage | Why |
|-------------|----------|-----|
| Research review | 10x+ | Prevents architectural misunderstandings |
| Plan review | 5-10x | Catches strategy errors before coding |
| Code review | 1x | Verifies correctness (too late to pivot) |

## Three-Phase Workflow

```
┌─────────────────────────────────────────────────────────────────┐
│                     SPEC-DRIVEN DEVELOPMENT                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  Phase 1: PLANNING          Phase 2: IMPLEMENTATION              │
│  ┌──────────────────┐       ┌──────────────────────────────┐    │
│  │ spec-product-    │       │ spec-execution-agent         │    │
│  │ manager          │       │                              │    │
│  │                  │       │  Task 1 → Approve            │    │
│  │ requirements.md  │──────▶│  Task 2 → Approve            │    │
│  │ design.md        │       │  Task 3 → Approve            │    │
│  │ tasks.md         │       │  ...                         │    │
│  └──────────────────┘       └──────────────────────────────┘    │
│         ↓                              ↓                         │
│     Approve                        Approve                       │
│                                                                  │
│  Phase 3: QUALITY                                                │
│  ┌──────────────────────────────────────────────────────┐       │
│  │ test-strategy-planner + code-reviewer                │       │
│  │                                                      │       │
│  │ test-strategy.md    coverage-analysis.md             │       │
│  │ quality-report.md                                    │       │
│  └──────────────────────────────────────────────────────┘       │
│                              ↓                                   │
│                          Complete                                │
└─────────────────────────────────────────────────────────────────┘
```

## Phase 1: Planning

**Agent:** `spec-product-manager`

**Creates:**
1. `requirements.md` - EARS format, user stories, acceptance criteria
2. `design.md` - Architecture, components, data models, API design
3. `tasks.md` - Granular, executable tasks with validation criteria

**Process:**
1. Gather context from codebase
2. Ask clarifying questions
3. Write requirements → **User approval**
4. Write design → **User approval**
5. Write tasks → **User approval**

## Phase 2: Implementation

**Agent:** `spec-execution-agent`

**Process:**
For each task in `tasks.md`:
1. Load and validate against requirements/design
2. Implement the task
3. Run validation criteria
4. Report status
5. **User approval** → Next task

**One task at a time with approval gates.**

## Phase 3: Quality Assurance

**Agents:** `test-strategy-planner`, `code-reviewer`

**Creates:**
1. `test-strategy.md` - Test plan and test cases
2. `coverage-analysis.md` - Coverage report
3. `quality-report.md` - Final quality status

**Quality Gates (Defaults):**
| Metric | Target |
|--------|--------|
| Line Coverage | ≥80% |
| Branch Coverage | ≥75% |
| Critical/High Vulnerabilities | 0 |
| All Tests | Passing |
| Complexity | ≤10 per function |

## Spec File Structure

```
.claude/specs/{feature_name}/
├── requirements.md        # WHAT we're building
├── design.md             # HOW we're building it
├── tasks.md              # STEPS to build it
├── test-strategy.md      # HOW we verify it
├── coverage-analysis.md  # TEST coverage report
└── quality-report.md     # FINAL quality status
```

## When to Use Spec-Driven Development

**Use for:**
- New features (3+ tasks)
- Architectural changes
- Multi-file modifications
- Features with unclear requirements
- High-risk changes

**Skip for:**
- Single-line fixes
- Typo corrections
- Small, obvious changes
- Emergency hotfixes (but spec afterward!)

## Commands

| Command | Description |
|---------|-------------|
| `/feature {name}` | Start new feature with spec workflow |
| `/implement {name}` | Execute tasks from existing spec |
| `/quality {name}` | Run quality checks on feature |
| `/spec-status {name}` | Check status of feature spec |

## Tips for Success

1. **Invest time in requirements** - Ambiguous requirements cause most rework
2. **Get approval at each gate** - Don't batch approvals
3. **Keep tasks small** - 2-4 hours of work each
4. **Reference existing patterns** - Consistency matters
5. **Don't skip validation** - Each task must be verified
6. **Update specs if needed** - Specs are living documents

## Integration with GitHub Issues

For features originating from GitHub Issues:
1. Reference the issue number in `requirements.md`
2. Link commits to the issue
3. Close the issue when quality report passes
