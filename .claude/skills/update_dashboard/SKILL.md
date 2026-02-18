# Update Dashboard - Agent Skill

## Description

Updates the Dashboard.md with current statistics, recent activity, and system health status.

## Trigger Phrase

```
/update-dashboard
```

## What It Does

1. **Counts** tasks in each folder (Needs_Action, Done, Pending_Approval, etc.)
2. **Extracts** recent activity from logs
3. **Calculates** performance metrics
4. **Updates** Dashboard.md with fresh data
5. **Reports** any critical issues

## Usage Examples

### Example: Daily Dashboard Update

```
User: /update-dashboard

Claude:
Scanning vault structure...

📊 Task Statistics:
- Pending Tasks: 3
- Pending Approvals: 1
- Completed Today: 5

📊 Recent Activity:
- Email processed from client@example.com
- File dropped: report.pdf
- Payment approval moved to Done

✓ Dashboard updated successfully
```

## Output Format

The Dashboard.md is updated with:

```markdown
### Quick Stats
- **Pending Tasks:** 3
- **Pending Approvals:** 1
- **Completed Today:** 5
- **Messages Processed:** 12

### System Health
- **Orchestrator:** ✅ Running
- **Gmail Watcher:** ✅ Running
- **File Watcher:** ✅ Running
- **Last Sync:** 5 minutes ago
```

## Automation

This skill should be called:
- After every task completion
- Every morning (8 AM)
- On demand by user
- Periodically by Orchestrator (every 5 checks)

## Metrics Tracked

- **Tasks Created:** Files in Needs_Action
- **Tasks In Progress:** Files in Plans
- **Pending Approvals:** Files in Pending_Approval
- **Completed Tasks:** Files in Done
- **Recent Activity:** Last 10 log entries
- **Watchers Status:** Last check timestamps

## Advanced Features

### Performance Metrics
- Average task completion time
- Most common task types
- Peak activity times
- Error rate

### Health Monitoring
- Watcher process status
- Vault disk usage
- API rate limits
- Error frequency

---

**Skill Version:** 1.0
**Last Updated:** 2026-02-19
**Status:** ✅ Ready for Bronze Tier
