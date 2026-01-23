#!/bin/bash
# Verify audit status before stopping
# Exit 0 with warnings only

AUDIT_FILE="${1:-implementation_audit.md}"

echo "=== Audit Completion Check ==="
echo ""

if [ ! -f "$AUDIT_FILE" ]; then
    echo "WARNING: $AUDIT_FILE not found"
    echo "Run auditor subagent to produce the audit report."
    exit 0
fi

# Check decision line if present
DECISION_LINE=$(grep -E "^\- \*\*Decision\*\*:" "$AUDIT_FILE" 2>/dev/null | tail -1 || true)

if echo "$DECISION_LINE" | grep -qi "APPROVED"; then
    echo "AUDIT STATUS: APPROVED"
elif echo "$DECISION_LINE" | grep -qi "NOT APPROVED"; then
    echo "AUDIT STATUS: NOT APPROVED"
    echo "WARNING: Audit not approved. Address gaps before completion."
elif [ -z "$DECISION_LINE" ]; then
    echo "AUDIT STATUS: UNKNOWN"
    echo "WARNING: No Decision line found in $AUDIT_FILE"
else
    echo "AUDIT STATUS: UNKNOWN"
    echo "WARNING: Could not determine audit decision from $AUDIT_FILE"
fi

exit 0
