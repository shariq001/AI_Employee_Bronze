#!/bin/bash
# AI Employee - Bronze Tier Demo Script
# This script demonstrates the complete workflow

set -e

echo "🎬 AI Employee - Bronze Tier Demo"
echo "=================================="
echo ""

# Configuration
VAULT_PATH="./AI_Employee_Vault"
DROP_FOLDER="$VAULT_PATH/Drop"
NEEDS_ACTION="$VAULT_PATH/Needs_Action"
PLANS="$VAULT_PATH/Plans"
PENDING_APPROVAL="$VAULT_PATH/Pending_Approval"
APPROVED="$VAULT_PATH/Approved"
DONE="$VAULT_PATH/Done"

# Color output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}Step 1: Creating test scenario...${NC}"
echo ""

# Create test email
echo "---
type: email
from: client@example.com
subject: Invoice for January
received: 2026-02-19T10:30:00Z
priority: high
---

# Email from Client A

Dear Sir/Madam,

Could you please send me the invoice for January?

Best regards,
Client A" > "$DROP_FOLDER/EMAIL_client_a_invoice.md"

echo -e "${GREEN}✓ Created test email in Drop folder${NC}"

# Create test file
echo "---
type: file_drop
original_name: report.pdf
file_type: Document
---

# New File: report.pdf

A report has been dropped for processing." > "$DROP_FOLDER/FILE_report.md"

echo -e "${GREEN}✓ Created test file drop${NC}"

echo ""
echo -e "${BLUE}Step 2: Waiting for File System Watcher to detect items...${NC}"
echo "        (This might take 30 seconds...)"
echo ""

# Wait for watcher to process
sleep 35

# Check if files were processed
if [ -f "$NEEDS_ACTION"/*.md ]; then
    echo -e "${GREEN}✓ Files detected in Needs_Action!${NC}"
    echo "  Files found:"
    ls -la "$NEEDS_ACTION"/ | grep -v "^total" | awk '{print "    - " $NF}'
else
    echo -e "${YELLOW}⚠ No files found in Needs_Action${NC}"
    echo "  The watcher might still be starting. Check watchers.log"
fi

echo ""
echo -e "${BLUE}Step 3: Simulating Claude processing...${NC}"
echo ""

# Create sample plans
for file in "$NEEDS_ACTION"/*.md; do
    if [ -f "$file" ]; then
        filename=$(basename "$file" .md)
        planfile="$PLANS/PLAN_${filename}.md"

        echo "---
created: 2026-02-19T10:35:00Z
status: pending
---

# Plan: Process $filename

## Objective
Process and categorize the incoming task.

## Analysis
- Source: Needs_Action folder
- File: $filename
- Priority: High

## Steps
- [x] Read task content
- [x] Check Company_Handbook.md rules
- [ ] Create action plan
- [ ] Request approval if needed
- [ ] Execute and log

## Next Actions
Review this plan and approve if appropriate." > "$planfile"

        echo -e "${GREEN}✓ Created plan: $planfile${NC}"
    fi
done

echo ""
echo -e "${BLUE}Step 4: Simulating approval request...${NC}"
echo ""

# Create sample approval request
echo "---
type: approval_request
action: email_send
to: client@example.com
subject: January 2026 Invoice
priority: high
status: pending
---

# Approval Required: Send Email to Client A

## Action Details
- **To:** client@example.com
- **Subject:** January 2026 Invoice
- **Priority:** High

## Message Preview
Dear Client A,

Please find attached your invoice for January 2026.

Best regards

## To Approve
Move this file to /Approved folder.

## To Reject
Move this file to /Rejected folder." > "$PENDING_APPROVAL/APPROVAL_invoice_client_a.md"

echo -e "${GREEN}✓ Created approval request${NC}"

echo ""
echo -e "${BLUE}Step 5: Dashboard Summary${NC}"
echo ""

echo "📊 Current Status:"
echo "  Needs_Action: $(ls "$NEEDS_ACTION"/*.md 2>/dev/null | wc -l) items"
echo "  Plans: $(ls "$PLANS"/*.md 2>/dev/null | wc -l) items"
echo "  Pending Approval: $(ls "$PENDING_APPROVAL"/*.md 2>/dev/null | wc -l) items"
echo "  Approved: $(ls "$APPROVED"/*.md 2>/dev/null | wc -l) items"
echo "  Done: $(ls "$DONE"/*.md 2>/dev/null | wc -l) items"

echo ""
echo -e "${BLUE}Step 6: Demo Workflow${NC}"
echo ""

echo "1️⃣  Review the pending approval:"
echo "   cat $PENDING_APPROVAL/APPROVAL_*.md"
echo ""

echo "2️⃣  To approve, move the file:"
echo "   mv $PENDING_APPROVAL/APPROVAL_*.md $APPROVED/"
echo ""

echo "3️⃣  Check the plans:"
echo "   cat $PLANS/PLAN_*.md"
echo ""

echo "4️⃣  After approval, execute (log the action):"
echo "   mv $APPROVED/APPROVAL_*.md $DONE/"
echo ""

echo -e "${GREEN}✅ Demo Complete!${NC}"
echo ""
echo "Next Steps:"
echo "  1. Review files in $VAULT_PATH/"
echo "  2. Check Approval files in $PENDING_APPROVAL/"
echo "  3. Approve by moving to $APPROVED/"
echo "  4. View completed in $DONE/"
echo ""
echo "For more details, check:"
echo "  - Dashboard.md (overview)"
echo "  - Company_Handbook.md (rules)"
echo "  - Logs/*.json (audit trail)"
echo ""
