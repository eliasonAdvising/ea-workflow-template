# /ea-sync - Sync Project with EA Back-Office

Sync issues, status, and metrics between GitHub and EA back-office.

## Usage

```
/ea-sync [options]
```

## Options

```
--issues      Sync GitHub issues to EA dashboard
--status      Update project status in EA
--metrics     Push project metrics to EA
--pull        Pull pending tickets from EA and create GitHub issues
--full        Full bi-directional sync
```

## Sync Operations

### 1. Issue Sync (GitHub → EA)

Push current GitHub issue status to EA back-office:

```typescript
// Get all open issues from GitHub
const issues = await octokit.issues.listForRepo({
  owner, repo,
  state: 'open',
  per_page: 100
});

// Sync to EA back-office
await fetch(`https://app.eliasonadvising.com/api/projects/${projectId}/sync/issues`, {
  method: 'POST',
  headers: { 'Authorization': `Bearer ${apiKey}` },
  body: JSON.stringify({
    issues: issues.map(issue => ({
      github_number: issue.number,
      github_url: issue.html_url,
      title: issue.title,
      state: issue.state,
      labels: issue.labels.map(l => l.name),
      created_at: issue.created_at,
      updated_at: issue.updated_at,
      assignees: issue.assignees.map(a => a.login)
    }))
  })
});
```

Output:
```
Syncing issues to EA back-office...

Found 15 open issues in GitHub
Synced: 15 issues
New in EA: 3
Updated: 12
Skipped: 0

✅ Issue sync complete
```

### 2. Ticket Pull (EA → GitHub)

Pull pending tickets from EA that haven't been converted to issues:

```typescript
// Get pending tickets for this project
const response = await fetch(
  `https://app.eliasonadvising.com/api/projects/${projectId}/tickets/pending`,
  { headers: { 'Authorization': `Bearer ${apiKey}` } }
);

const { tickets } = await response.json();

// Create GitHub issues for each
for (const ticket of tickets) {
  const issue = await octokit.issues.create({
    owner, repo,
    title: ticket.title,
    body: formatTicketBody(ticket),
    labels: ticket.labels
  });

  // Mark ticket as converted in EA
  await markTicketConverted(ticket.id, issue.number);

  // Tag @claude if auto-claude
  if (ticket.auto_claude) {
    await octokit.issues.createComment({
      owner, repo,
      issue_number: issue.number,
      body: '@claude Please analyze and address this issue.'
    });
  }
}
```

Output:
```
Pulling pending tickets from EA back-office...

Found 3 pending tickets

Creating GitHub issues:
1. [BUG] Login timeout on mobile → #47 (auto-claude: yes)
2. [FEATURE] Export to CSV → #48 (auto-claude: no)
3. [BUG] Typo in error message → #49 (auto-claude: yes)

✅ Created 3 GitHub issues
✅ Tagged @claude on 2 issues
```

### 3. Status Sync

Push project status to EA dashboard:

```typescript
// Gather project metrics
const metrics = {
  open_issues: await countIssues('open'),
  closed_this_week: await countClosedSince(weekAgo),
  open_prs: await countPRs('open'),
  last_commit: await getLastCommitDate(),
  test_coverage: await getTestCoverage(),  // if available
  build_status: await getBuildStatus()      // if CI configured
};

// Gather milestone progress
const milestones = await getMilestoneProgress();

// Push to EA
await fetch(`https://app.eliasonadvising.com/api/projects/${projectId}/status`, {
  method: 'POST',
  headers: { 'Authorization': `Bearer ${apiKey}` },
  body: JSON.stringify({
    metrics,
    milestones,
    last_sync: new Date().toISOString()
  })
});
```

Output:
```
Syncing project status to EA...

Metrics:
- Open issues: 15
- Closed this week: 8
- Open PRs: 2
- Last commit: 2 hours ago
- Build status: passing

Milestones:
- MVP: 75% complete (6/8 issues)
- v1.1: 20% complete (2/10 issues)

✅ Status synced to EA dashboard
```

### 4. Full Sync

Performs all sync operations:

```
/ea-sync --full
```

Output:
```
🔄 Full EA Sync

[1/4] Pulling pending tickets from EA...
      Created 3 new GitHub issues

[2/4] Syncing GitHub issues to EA...
      Synced 18 issues

[3/4] Updating project status...
      Metrics and milestones updated

[4/4] Syncing labels and config...
      Labels in sync
      Config unchanged

✅ Full sync complete

Summary:
- Tickets pulled: 3
- Issues synced: 18
- Status updated: yes
- Next auto-sync: in 1 hour
```

## Automatic Sync

The plugin can set up automatic syncing via GitHub Actions:

**Add to `.github/workflows/ea-sync.yml`:**

```yaml
name: EA Back-Office Sync

on:
  schedule:
    - cron: '0 * * * *'  # Every hour
  workflow_dispatch:      # Manual trigger

jobs:
  sync:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Sync with EA
        run: |
          # Pull pending tickets
          curl -X POST \
            -H "Authorization: Bearer ${{ secrets.EA_API_KEY }}" \
            https://app.eliasonadvising.com/api/projects/${{ secrets.EA_PROJECT_ID }}/sync

      - name: Create issues from tickets
        uses: actions/github-script@v7
        with:
          script: |
            // Script to create issues from synced tickets
```

## Conflict Resolution

If the same issue exists in both systems:

```
⚠️ Conflict detected:

GitHub #45: "Fix login bug"
  Status: closed
  Updated: 2 hours ago

EA Ticket EA-123: "Fix login bug"
  Status: open
  Updated: 1 hour ago

Options:
1. Use GitHub status (closed)
2. Use EA status (open)
3. Keep both, mark for manual review
4. Skip this issue

Choice: _
```
