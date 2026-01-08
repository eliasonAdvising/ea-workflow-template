# /ea-register - Register Project with EA Back-Office

Register this project with the Eliason Advising back-office system for centralized issue management.

## Usage

```
/ea-register [--api-key KEY]
```

## Prerequisites

1. Project must have GitHub remote configured
2. EA back-office API key (get from app.eliasonadvising.com)

## Registration Process

### Step 1: Gather Project Information

```
Detecting project information...

Repository: owner/repo-name
Branch: main
Package name: my-project (from package.json)
Description: {from package.json or ask}
```

### Step 2: Get API Key

```
To register with EA back-office, you need an API key.

Options:
1. Enter existing API key
2. Open app.eliasonadvising.com to generate one
3. Skip registration for now

Choice: _
```

If API key provided, save to `.env`:
```bash
EA_API_KEY=your-api-key-here
EA_PROJECT_ID=generated-after-registration
```

### Step 3: Configure Notifications

```
Configure notification preferences:

1. Slack channel for alerts: #my-project
2. Email for high-priority: team@example.com
3. Auto-assign @claude for: [low, medium] priority issues
4. QA tester username: @qa-user

Save these settings? (y/n)
```

### Step 4: Register with API

```typescript
const registration = await fetch('https://app.eliasonadvising.com/api/projects', {
  method: 'POST',
  headers: {
    'Authorization': `Bearer ${apiKey}`,
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    name: repoName,
    display_name: displayName,
    github_repo: `${owner}/${repo}`,
    description: description,

    // Auto-Claude configuration
    auto_claude_config: {
      enabled: true,
      priority_threshold: 'medium',  // auto-claude for low and medium
      excluded_labels: ['security', 'data-migration']
    },

    // Notification preferences
    notifications: {
      slack_channel: slackChannel,
      email: notificationEmail,
      alert_priorities: ['critical', 'high']
    },

    // QA configuration
    qa_config: {
      tester_username: qaUsername,
      auto_assign_testing: true
    },

    // Weekly summary
    weekly_summary: {
      enabled: true,
      day: 1,  // Monday
      webhook_url: webhookUrl
    }
  })
});

const { project_id } = await registration.json();
```

### Step 5: Update Local Config

Add to `.env`:
```bash
EA_PROJECT_ID={project_id}
```

Update `CLAUDE.md` with integration info:
```markdown
## EA Back-Office Integration

This project is registered with EA back-office.
- **Project ID**: {project_id}
- **Dashboard**: https://app.eliasonadvising.com/projects/{project_id}

Issues can be created via:
- Direct GitHub issue creation
- Email to support@eliasonadvising.com
- EA intake API
```

### Step 6: Verify Connection

```
Testing connection to EA back-office...

✅ Project registered successfully
✅ Webhook endpoint configured
✅ Auto-Claude routing enabled
✅ Notification preferences saved

Project ID: ea-proj-abc123
Dashboard: https://app.eliasonadvising.com/projects/ea-proj-abc123

Your project is now connected to EA back-office!

Incoming tickets to EA will be routed to this repo based on:
- Project name matching
- Keywords in ticket content
- Manual routing rules

To test: Send an email to support@eliasonadvising.com mentioning this project.
```

## Configuration File

Creates `.claude/ea-config.json`:

```json
{
  "project_id": "ea-proj-abc123",
  "registered_at": "2026-01-08T12:00:00Z",
  "github_repo": "owner/repo-name",

  "auto_claude": {
    "enabled": true,
    "priority_threshold": "medium",
    "excluded_labels": ["security", "data-migration"]
  },

  "notifications": {
    "slack_channel": "#my-project",
    "email": "team@example.com",
    "alert_priorities": ["critical", "high"]
  },

  "qa": {
    "tester_username": "qa-user",
    "auto_assign": true
  },

  "weekly_summary": {
    "enabled": true,
    "day": 1
  }
}
```

## Updating Registration

To update settings after registration:

```
/ea-register --update
```

This will:
1. Load current config from `.claude/ea-config.json`
2. Allow editing of settings
3. Push updates to EA back-office API
