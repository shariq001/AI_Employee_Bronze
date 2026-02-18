# Process Inbox - Agent Skill

## Description

This skill empowers Claude to autonomously process tasks from the Inbox, create plans, and request approvals for actions following company guidelines.

## Trigger Phrase

```
/process-inbox
```

Or invoke directly:

```
claudia process-inbox
```

## What It Does

1. **Reads** all markdown files from `/Needs_Action` folder
2. **Analyzes** each task and its content
3. **Plans** the necessary steps in `/Plans` folder
4. **Requests** human approval when needed in `/Pending_Approval` folder
5. **Logs** all actions to `/Logs` folder
6. **Moves** completed files to `/Done` folder

## Usage Examples

### Example 1: Simple File Processing

```
User: /process-inbox

Claude:
I found 1 new task in /Needs_Action:
- FILE_20260219_101030_report.md

Let me analyze this task...

✓ Created plan: /Plans/PLAN_report_review.md
✓ Logged action
✓ Moved to /Done
```

### Example 2: Action Requiring Approval

```
User: /process-inbox

Claude:
Found EMAIL task from client@example.com about invoice payment.

✓ Checked Company_Handbook.md rules
✓ Payment amount: $500 (requires approval)
✓ Created approval request: /Pending_Approval/PAYMENT_client_500.md

Waiting for human approval...
```

## Implementation Details

### Files Modified
- Reads: `/Needs_Action/*.md`
- Reads: `/Company_Handbook.md`
- Creates: `/Plans/*.md`, `/Pending_Approval/*.md`, `/Logs/*.json`
- Moves: Files to `/Done`

### Decision Logic

The skill uses these rules from Company_Handbook.md:

- **Emails to known contacts:** Can draft reply without approval
- **Unknown senders:** Flag for human review
- **Payments < $50:** Auto-approve if recurring vendor
- **Payments > $50:** Always require approval
- **Sensitive keywords:** Immediate escalation (legal, confidential, contract)

### Output Format

All plans created follow this format:

```
---
created: 2026-02-19T10:00:00Z
status: pending
task_id: unique_identifier
---

# Plan: [Task Name]

## Objective
[What needs to be accomplished]

## Analysis
- Sender/Source: ...
- Key Details: ...
- Rules Applied: ...

## Steps
- [ ] Step 1
- [ ] Step 2
- [ ] Step 3

## Approval Required?
[Yes/No - and why]
```

## Security Considerations

⚠️ **This skill respects Company_Handbook.md rules:**
- Never auto-approves high-value payments
- Always flags sensitive content
- Only processes tasks in the vault
- Logs all decisions for audit

## Limitations (Bronze Tier)

- No external API calls (use Cloud MCP servers)
- No email sending (creates draft approval files)
- No social media posting (creates scheduled posts for approval)
- Manual file movement between folders (future: automation)

## Next Steps

After using this skill:

1. **Review Plans** in `/Plans` folder
2. **Move Approved** files to `/Approved` folder
3. **Orchestrator** will execute approved actions
4. **Check Logs** for audit trail

## Advanced Configuration

To customize rules, edit `/Company_Handbook.md`:
- Add/remove approved contacts
- Adjust payment approval thresholds
- Define escalation keywords
- Set response time SLAs

---

**Skill Version:** 1.0
**Last Updated:** 2026-02-19
**Status:** ✅ Ready for Bronze Tier
