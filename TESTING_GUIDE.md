# AI Employee Bronze Tier - Complete Testing Guide

**Purpose:** Verify all components work correctly
**Time Required:** 30-45 minutes
**Difficulty:** Beginner-Friendly

---

## 📋 Table of Contents

1. [Pre-Test Setup](#pre-test-setup)
2. [Automated Test Suite](#automated-test-suite)
3. [Manual Testing Workflow](#manual-testing-workflow)
4. [Troubleshooting](#troubleshooting)
5. [Verification Checklist](#verification-checklist)

---

## Pre-Test Setup

### Step 1: Verify Installation

```bash
# Navigate to project directory
cd AI_Employee_Bronze

# Check Python version
python --version
# Expected: Python 3.8 or higher

# Check Claude Code
claude --version
# Expected: version number (e.g., claude-code 1.0.0)
```

### Step 2: Install Dependencies (if not done)

```bash
# Install required packages
pip install -r requirements.txt

# Verify installation
python -c "import watchdog; print('✓ watchdog installed')"
```

### Step 3: Create .env File

```bash
# Copy environment template
cp .env.example .env

# Check it was created
cat .env
# Should show: VAULT_PATH=./AI_Employee_Vault
```

---

## Automated Test Suite

### Run Full Test Suite

```bash
# Navigate to tests directory
cd tests

# Run all tests
python test_bronze_tier.py

# Or specify vault path
python test_bronze_tier.py --vault ../AI_Employee_Vault
```

**Expected Output:**
```
============================================================
        AI EMPLOYEE BRONZE TIER - TEST SUITE
============================================================

PHASE 1: VAULT STRUCTURE TESTS
✓ Folder exists: Drop
✓ Folder exists: Inbox
✓ Folder exists: Needs_Action
✓ Folder exists: Plans
✓ Folder exists: Pending_Approval
✓ Folder exists: Approved
✓ Folder exists: Rejected
✓ Folder exists: Done
✓ Folder exists: Logs

... [more tests] ...

============================================================
                   TEST SUMMARY
============================================================
Passed:  45
Failed:  0
Skipped: 2
Total:   47

Success Rate: 95.7%
✓ ALL TESTS PASSED!
```

### What Each Test Phase Checks

| Phase | What It Tests | Expected Result |
|-------|--------------|-----------------|
| 1 | Vault folder structure exists | 9 folders present |
| 2 | Core files exist | Dashboard, Handbook, etc. |
| 3 | File content is complete | Required sections present |
| 4 | Python modules importable | All imports successful |
| 5 | File watcher can create files | Test files created |
| 6 | Action files can be created | Needs_Action populated |
| 7 | File movement through folders | Files move correctly |
| 8 | Logging system works | JSON logs created |
| 9 | Configuration files present | requirements.txt, .env |
| 10 | Documentation complete | README, guides exist |
| 11 | Startup scripts exist | sh and bat files present |

---

## Manual Testing Workflow

### Test 1: Verify Directory Structure (5 minutes)

**Objective:** Confirm all folders exist

```bash
# List all vault directories
ls -la AI_Employee_Vault/

# You should see these folders:
# Drop/
# Inbox/
# Needs_Action/
# Plans/
# Pending_Approval/
# Approved/
# Rejected/
# Done/
# Logs/
```

**Verification:**
- [ ] All 9 folders exist
- [ ] Folders are empty or have minimal test files
- [ ] No errors when listing

---

### Test 2: Verify Core Files (5 minutes)

**Objective:** Check that main vault files exist and have content

```bash
# Check Dashboard.md
cat AI_Employee_Vault/Dashboard.md | head -20

# Check Company_Handbook.md
cat AI_Employee_Vault/Company_Handbook.md | head -20

# Check file sizes
ls -lh AI_Employee_Vault/*.md
```

**Expected Output:**
```
-rw-r--r--  1 user  group  4.2K Feb 19 10:00 Dashboard.md
-rw-r--r--  1 user  group  18K  Feb 19 10:00 Company_Handbook.md
-rw-r--r--  1 user  group  2.1K Feb 19 10:00 Business_Goals.md
-rw-r--r--  1 user  group  1.5K Feb 19 10:00 Approved_Contacts.md
```

**Verification:**
- [ ] Dashboard.md exists and >100 bytes
- [ ] Company_Handbook.md exists and >500 bytes
- [ ] Business_Goals.md exists
- [ ] Approved_Contacts.md exists

---

### Test 3: File Drop Detection (10 minutes)

**Objective:** Test that the FileSystemWatcher detects new files

#### Terminal 1 - Start the Watcher

```bash
# Start file system watcher
python watchers/filesystem_watcher.py AI_Employee_Vault AI_Employee_Vault/Drop

# Expected output:
# 2026-02-20 10:00:00,000 - FileSystemWatcher - INFO - Watcher initialized: FileSystemWatcher
# 2026-02-20 10:00:00,100 - FileSystemWatcher - INFO - Monitoring folder: /path/to/AI_Employee_Vault/Drop
```

#### Terminal 2 - Drop Test Files

```bash
# Create a test file in Drop folder
echo "This is a test invoice" > AI_Employee_Vault/Drop/test_invoice.txt

# Create another test
echo "Test document content" > AI_Employee_Vault/Drop/test_document.txt

# Wait 30-60 seconds for detection
sleep 45
```

#### Verification in Terminal 1

```bash
# Watch for output like:
# Found 2 new items
# Created action file: FILE_20260220_101030_test_invoice.md
```

#### Verify Action Files Were Created

```bash
# Terminal 2 - Check if action files appeared
ls -la AI_Employee_Vault/Needs_Action/

# You should see:
# FILE_20260220_101030_test_invoice.md
# FILE_20260220_101045_test_document.md
```

**Verification:**
- [ ] Files appear in Needs_Action/ folder
- [ ] Files have FILE_ prefix
- [ ] Files contain markdown metadata
- [ ] Original files still in Drop/ folder

---

### Test 4: Claude Processing (15 minutes)

**Objective:** Test that Claude can read and process tasks

#### Step 1: Verify Claude Is Installed

```bash
# Check Claude installation
which claude
# or (Windows)
where claude

# Should output path to claude executable
```

#### Step 2: Start Claude

```bash
# Start Claude in interactive mode
claude

# You should see:
# Claude Code v1.0.0
# Ready for input
```

#### Step 3: Invoke Process Inbox Skill

```
In Claude terminal, type:

/process-inbox
```

**Expected Claude Output:**
```
I'll check the /Needs_Action folder and process any tasks...

Found 2 tasks:
- FILE_20260220_101030_test_invoice.md
- FILE_20260220_101045_test_document.md

Analyzing tasks...
✓ Created plan: Plans/PLAN_test_invoice.md
✓ Created plan: Plans/PLAN_test_document.md
✓ Updated Dashboard.md
✓ Processed 2 tasks

Tasks complete!
```

#### Step 4: Verify Plans Were Created

```bash
# Terminal 2 - Check if plans were created
ls -la AI_Employee_Vault/Plans/

# You should see:
# PLAN_test_invoice.md
# PLAN_test_document.md
```

```bash
# View a plan file
cat AI_Employee_Vault/Plans/PLAN_test_invoice.md

# Should contain:
# ---
# created: 2026-02-20T...
# status: pending
# ---
#
# # Plan: ...
```

**Verification:**
- [ ] Claude processes /process-inbox without errors
- [ ] Plans created in /Plans folder
- [ ] Plan files contain markdown metadata
- [ ] Dashboard.md updated

---

### Test 5: Approval Workflow (10 minutes)

**Objective:** Test file movement through approval folders

#### Step 1: Create an Approval Request

```bash
# Manually create an approval request
cat > AI_Employee_Vault/Pending_Approval/APPROVAL_test_payment.md << 'EOF'
---
type: approval_request
action: payment
amount: 500.00
recipient: Test Client
status: pending
---

# Approval Required: Test Payment

Amount: $500.00
Recipient: Test Client

This is a test approval request.
EOF
```

#### Step 2: Verify File in Pending_Approval

```bash
# Check file exists
ls -la AI_Employee_Vault/Pending_Approval/

# Should show:
# APPROVAL_test_payment.md
```

#### Step 3: Simulate Approval (Approve It)

```bash
# Move file to Approved folder
mv AI_Employee_Vault/Pending_Approval/APPROVAL_test_payment.md \
   AI_Employee_Vault/Approved/APPROVAL_test_payment.md

# Verify move
ls -la AI_Employee_Vault/Approved/
```

#### Step 4: Simulate Execution (Move to Done)

```bash
# Move from Approved to Done
mv AI_Employee_Vault/Approved/APPROVAL_test_payment.md \
   AI_Employee_Vault/Done/APPROVAL_test_payment.md

# Verify
ls -la AI_Employee_Vault/Done/
```

**Verification:**
- [ ] File created in Pending_Approval
- [ ] File moved to Approved (no longer in Pending_Approval)
- [ ] File moved to Done (no longer in Approved)
- [ ] File can be read at each stage

---

### Test 6: Logging System (5 minutes)

**Objective:** Verify audit logs are created

```bash
# Check if log file was created
ls -la AI_Employee_Vault/Logs/

# Should see file named: 2026-02-20.json
cat AI_Employee_Vault/Logs/2026-02-20.json

# Should contain JSON entries like:
# {"timestamp": "2026-02-20T10:00:00...", "action_type": "file_drop", ...}
```

**Verification:**
- [ ] Log file exists with today's date
- [ ] Log file contains JSON entries
- [ ] Each entry has timestamp and action_type
- [ ] Log format is valid JSON

---

### Test 7: Dashboard Update (5 minutes)

**Objective:** Verify Dashboard metrics update

```bash
# Check original dashboard
cat AI_Employee_Vault/Dashboard.md | grep -A 3 "Quick Stats"

# Run dashboard update in Claude
# In Claude terminal, type:
/update-dashboard

# Check updated dashboard
cat AI_Employee_Vault/Dashboard.md | grep -A 3 "Quick Stats"

# Should show updated numbers:
# - Pending Tasks: 0 (was 2)
# - Pending Approvals: 0 (was 1)
# - Completed Today: 3 (increased)
```

**Verification:**
- [ ] Dashboard.md can be read
- [ ] Metrics change after `/update-dashboard`
- [ ] Numbers reflect actual task counts
- [ ] Last Updated timestamp changes

---

### Test 8: End-to-End Workflow (10 minutes)

**Objective:** Complete one full workflow from start to finish

#### Full Workflow Test

```bash
# STEP 1: Create input file
echo "Process this important task" > AI_Employee_Vault/Drop/workflow_test.txt

# STEP 2: Wait for detection (30-60 seconds)
sleep 45

# STEP 3: Check action created
ls AI_Employee_Vault/Needs_Action/ | grep workflow

# STEP 4: Process with Claude
# In Claude terminal:
/process-inbox

# STEP 5: Verify plan created
ls AI_Employee_Vault/Plans/ | grep workflow

# STEP 6: Check if approval needed
# Some tasks may create approval requests:
ls AI_Employee_Vault/Pending_Approval/

# STEP 7: If approval exists, move to Approved
# (if applicable)

# STEP 8: Update dashboard
# In Claude terminal:
/update-dashboard

# STEP 9: Verify completion
# Check that files moved correctly
echo "Needs_Action: $(ls AI_Employee_Vault/Needs_Action | wc -l) items"
echo "Plans: $(ls AI_Employee_Vault/Plans | wc -l) items"
echo "Done: $(ls AI_Employee_Vault/Done | wc -l) items"

# STEP 10: Check logs
tail -5 AI_Employee_Vault/Logs/*.json
```

**Verification:**
- [ ] File detected in Needs_Action
- [ ] Claude processes without error
- [ ] Plan created in Plans folder
- [ ] Dashboard updates with metrics
- [ ] Files organized correctly

---

## Troubleshooting

### Issue: "Command not found: claude"

**Solution:**
```bash
# Reinstall Claude Code
npm install -g @anthropic/claude-code

# Verify installation
claude --version
```

### Issue: "FileSystemWatcher not found"

**Solution:**
```bash
# Navigate to watchers directory
cd watchers

# Run with Python path
python filesystem_watcher.py ../AI_Employee_Vault ../AI_Employee_Vault/Drop
```

### Issue: "Files not appearing in Needs_Action"

**Solution:**
```bash
# 1. Check if watcher is running
ps aux | grep filesystem_watcher

# 2. Check watcher permissions
ls -la AI_Employee_Vault/Drop/

# 3. Check file permissions
chmod 755 watchers/filesystem_watcher.py

# 4. Re-run watcher with debug output
python watchers/filesystem_watcher.py ../AI_Employee_Vault ../AI_Employee_Vault/Drop
```

### Issue: "Claude skill not found"

**Solution:**
```bash
# Make sure you're in Claude terminal
# Type: /process-inbox

# Or use full command:
claude skill process_inbox
```

### Issue: "Log file not found"

**Solution:**
```bash
# Check if Logs directory exists
mkdir -p AI_Employee_Vault/Logs

# Manually create log entry
echo '{"timestamp":"2026-02-20T10:00:00Z","action":"test"}' >> AI_Employee_Vault/Logs/2026-02-20.json

# Verify
cat AI_Employee_Vault/Logs/2026-02-20.json
```

---

## Verification Checklist

### Phase 1: Infrastructure ✓

- [ ] Python 3.8+ installed
- [ ] Claude Code installed and working
- [ ] All dependencies installed
- [ ] .env file created
- [ ] Vault directories created (9 folders)

### Phase 2: Core Files ✓

- [ ] Dashboard.md exists (>100 bytes)
- [ ] Company_Handbook.md exists (>500 bytes)
- [ ] Business_Goals.md exists
- [ ] Approved_Contacts.md exists
- [ ] All files are readable

### Phase 3: Watchers ✓

- [ ] FileSystemWatcher starts without error
- [ ] Detects file drops in Drop/ folder
- [ ] Creates action files in Needs_Action/
- [ ] Handles multiple files
- [ ] Logs all detections

### Phase 4: Claude Integration ✓

- [ ] Claude can read from /Needs_Action
- [ ] `/process-inbox` skill works
- [ ] Plans created in /Plans
- [ ] Dashboard updated
- [ ] No errors in processing

### Phase 5: Approval Workflow ✓

- [ ] Approval files created in /Pending_Approval
- [ ] Files can be moved to /Approved
- [ ] Files can be moved to /Done
- [ ] Approvals are logged

### Phase 6: Logging ✓

- [ ] Log files created with date
- [ ] Log entries are JSON format
- [ ] Each entry has timestamp
- [ ] Action types recorded

### Phase 7: Dashboard ✓

- [ ] Dashboard shows task metrics
- [ ] Metrics update after `/update-dashboard`
- [ ] Statistics are accurate
- [ ] Activity log displays

### Phase 8: End-to-End ✓

- [ ] File drop → Action file (detected)
- [ ] Action file → Plan (processed by Claude)
- [ ] Plan → Approval (if sensitive)
- [ ] Approval → Done (approved and executed)
- [ ] All actions logged

---

## Quick Test Summary

**Minimum Tests (10 minutes):**
1. Run automated test suite
2. Create test file in Drop/
3. Wait 30 seconds
4. Check Needs_Action/
5. Run `/process-inbox` in Claude
6. Check Plans/ folder
7. Check Logs/

**Complete Tests (30 minutes):**
All above plus:
8. Test approval workflow
9. Test file movements
10. Verify Dashboard update
11. Check logging system

**Full Validation (45 minutes):**
All above plus:
12. Run demo.sh script
13. Manual CLI testing
14. Stress test with 10+ files
15. Verify error handling

---

## Success Criteria

Your Bronze Tier implementation is **WORKING** if:

✅ Automated test suite shows >90% pass rate
✅ FileSystemWatcher detects files
✅ Claude processes /process-inbox without error
✅ Plans are created in /Plans folder
✅ Approval workflow works (move files)
✅ Logs are created in /Logs folder
✅ Dashboard updates with `/update-dashboard`
✅ End-to-end workflow completes

**If all above pass:** 🎉 **Your system is ready!**

---

## Next Steps

After passing all tests:

1. **Customize** - Edit Company_Handbook.md with your rules
2. **Add Contacts** - Update Approved_Contacts.md
3. **Set Goals** - Configure Business_Goals.md
4. **Deploy** - Use startup.sh to run 24/7
5. **Upgrade** - Plan Silver Tier features

---

## Test Results Log

Test results are automatically saved to:
```
AI_Employee_Vault/Logs/test_results.json
```

View results:
```bash
cat AI_Employee_Vault/Logs/test_results.json | jq .
```

---

## Support

### If Tests Fail:

1. Read the error message carefully
2. Check troubleshooting section above
3. Review ARCHITECTURE.md for design
4. Check README.md for setup steps
5. Review logs in AI_Employee_Vault/Logs/

### Common Fixes:

```bash
# Clear old test files
rm -rf AI_Employee_Vault/Needs_Action/*
rm -rf AI_Employee_Vault/Plans/*
rm -rf AI_Employee_Vault/Done/*

# Restart services
pkill -f "python.*watcher"
python watchers/filesystem_watcher.py AI_Employee_Vault AI_Employee_Vault/Drop &

# Re-run tests
python tests/test_bronze_tier.py
```

---

**Happy Testing! 🧪**

Last Updated: 2026-02-20
