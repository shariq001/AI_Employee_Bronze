# Quick Test Reference Card

**Print this page for quick reference while testing!**

---

## 🚀 30-Second System Check

```bash
# 1. Check setup
ls AI_Employee_Vault/ | wc -l    # Should show 9+ items

# 2. Start watcher (Terminal 1)
python watchers/filesystem_watcher.py AI_Employee_Vault AI_Employee_Vault/Drop

# 3. Drop test file (Terminal 2)
echo "test" > AI_Employee_Vault/Drop/test.txt

# 4. Check detection (after 30 sec)
ls AI_Employee_Vault/Needs_Action/

# 5. Process with Claude (Terminal 3)
# In Claude: /process-inbox

# 6. Verify (Terminal 2)
ls AI_Employee_Vault/Plans/
ls AI_Employee_Vault/Logs/
```

---

## 🧪 Full Automated Test (2 minutes)

```bash
cd tests
python test_bronze_tier.py
```

**Expected:** All tests PASS ✓

---

## 📋 Manual Test Checklist

| Test | Command | Expected |
|------|---------|----------|
| Folders exist | `ls AI_Employee_Vault/` | 9 folders |
| Files exist | `ls AI_Employee_Vault/*.md` | 4 files |
| Watcher runs | `python watchers/filesystem_watcher.py ...` | No errors |
| File drop detected | `echo "x" > AI_Employee_Vault/Drop/x.txt` (wait 30s) | Action file created |
| Claude processes | `/process-inbox` | Plan created |
| Approval works | `mv Pending_Approval/* Approved/` | File moves |
| Logs created | `cat AI_Employee_Vault/Logs/*.json` | JSON output |
| Dashboard updates | `/update-dashboard` | Metrics change |

---

## ⚡ 5-Minute Quick Test

```bash
# 1. Run tests
python tests/test_bronze_tier.py

# 2. Verify structure
echo "Status: $(ls AI_Employee_Vault/ | wc -l) folders found"

# 3. Create test file
echo "Quick test $(date)" > AI_Employee_Vault/Drop/quick_test_$(date +%s).txt

# 4. Check detection
sleep 35
echo "Actions: $(ls AI_Employee_Vault/Needs_Action | wc -l) detected"

# 5. Process
# In Claude: /process-inbox

# 6. Verify completion
echo "Plans: $(ls AI_Employee_Vault/Plans | wc -l)"
echo "Done: $(ls AI_Employee_Vault/Done | wc -l)"
```

---

## 🔧 Troubleshooting Commands

| Problem | Command |
|---------|---------|
| Claude not found | `which claude` or `npm install -g @anthropic/claude-code` |
| No watchers running | `ps aux \| grep filesystem_watcher` |
| Files not moving | `ls AI_Employee_Vault/*/` to see all folders |
| Logs missing | `mkdir -p AI_Employee_Vault/Logs` |
| Test failed | `cat AI_Employee_Vault/Logs/test_results.json` |

---

## 📊 Test Status Dashboard

```bash
# All-in-one status check
echo "=== VAULT STATUS ==="
echo "Needs_Action: $(ls AI_Employee_Vault/Needs_Action 2>/dev/null | wc -l)"
echo "Plans: $(ls AI_Employee_Vault/Plans 2>/dev/null | wc -l)"
echo "Pending_Approval: $(ls AI_Employee_Vault/Pending_Approval 2>/dev/null | wc -l)"
echo "Approved: $(ls AI_Employee_Vault/Approved 2>/dev/null | wc -l)"
echo "Done: $(ls AI_Employee_Vault/Done 2>/dev/null | wc -l)"
echo "Logs: $(ls AI_Employee_Vault/Logs 2>/dev/null | wc -l)"
```

---

## ✅ Success Signs

Look for these signs of success:

- ✅ No Python errors
- ✅ Files detected in Needs_Action/
- ✅ Claude processes without error
- ✅ Plans created in Plans/
- ✅ JSON logs created in Logs/
- ✅ Dashboard metrics update
- ✅ Files move through folders

---

## ❌ Common Failures & Fixes

| Error | Fix |
|-------|-----|
| ModuleNotFoundError | `pip install -r requirements.txt` |
| "claude not found" | `npm install -g @anthropic/claude-code` |
| No files detected | Check watcher is running: `ps aux \| grep watcher` |
| Plan not created | Run `/process-inbox` manually in Claude |
| Approval file stuck | `mv Pending_Approval/* Approved/` manually |
| No logs created | `mkdir -p AI_Employee_Vault/Logs` |

---

## 🎯 Expected Test Output

### Automated Test (test_bronze_tier.py)

```
✓ Folder exists: Drop
✓ Folder exists: Needs_Action
✓ Folder exists: Plans
✓ Folder exists: Done
✓ File: Dashboard.md
✓ File: Company_Handbook.md
[... more tests ...]
Success Rate: 95.7%
✓ ALL TESTS PASSED!
```

### File Drop Detection (filesystem_watcher)

```
FileSystemWatcher - INFO - Watcher initialized
FileSystemWatcher - INFO - Monitoring folder: .../Drop
FileSystemWatcher - INFO - Found 1 new items
FileSystemWatcher - INFO - Created action file: FILE_...md
```

### Claude Processing (/process-inbox)

```
Found 1 task in /Needs_Action
✓ Created plan: /Plans/PLAN_...md
✓ Updated Dashboard.md
✓ Logged 1 action
Tasks complete!
```

---

## 📝 Test Forms

### Test 1: Setup Verification

```
Date: _______________
Time: _______________

□ Python installed: _______________
□ Claude installed: _______________
□ Dependencies: _______________
□ .env created: _______________
□ Vault folders: _______________
```

### Test 2: Functionality Check

```
Date: _______________

□ Watcher starts: Y/N
□ File detected: Y/N Time: ___
□ Action created: Y/N
□ Claude processes: Y/N
□ Plan created: Y/N
□ Logs updated: Y/N
□ Dashboard updates: Y/N
```

### Test 3: Full Workflow

```
Date: _______________

Start Time: _______________
□ File dropped
□ Detected (time: _____s)
□ Action created
□ Claude ran
□ Plan created
□ Approval created (if needed)
□ File moved to Done
End Time: _______________
Total Time: _______________
```

---

## 🔗 Important Files

| File | Purpose |
|------|---------|
| `tests/test_bronze_tier.py` | Automated testing |
| `TESTING_GUIDE.md` | Detailed test steps |
| `watchers/filesystem_watcher.py` | File detection |
| `orchestrator.py` | Task coordination |
| `AI_Employee_Vault/Logs/` | Test results |

---

## 💡 Pro Tips

1. **Run watcher in separate terminal** - Makes detection visible
2. **Create unique filenames** - Use timestamps: `test_$(date +%s).txt`
3. **Don't delete test files** - They help debug issues
4. **Check logs first** - Logs contain error details
5. **Run tests frequently** - Catch issues early

---

## 🎓 Learning Path

1. Start: `TESTING_GUIDE.md`
2. Reference: This card
3. Automate: `test_bronze_tier.py`
4. Extend: Add your own tests

---

## 📞 Quick Help

- **Setup issues?** → Read `GETTING_STARTED.md`
- **How does it work?** → Read `ARCHITECTURE.md`
- **What's failing?** → Check `AI_Employee_Vault/Logs/`
- **Need more help?** → See `README.md`

---

**Keep this handy during testing!** 📌

Last Updated: 2026-02-20
