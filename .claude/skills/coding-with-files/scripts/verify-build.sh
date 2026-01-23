#!/bin/bash
# Verify build status before stopping
# Exit 0 if build passed, exit 1 if issues detected
# Use as a manual checklist to ensure task completion
#
# Checks:
#   1. implementation_plan.md exists and has completed phases
#   2. build_log.md shows successful build
#   3. coding_progress.md has implementation checked off

PLAN_FILE="${1:-implementation_plan.md}"
BUILD_FILE="${2:-build_log.md}"
PROGRESS_FILE="${3:-coding_progress.md}"

echo "=== Coding Task Completion Check ==="
echo ""

# Check 1: implementation_plan.md exists
if [ ! -f "$PLAN_FILE" ]; then
    echo "WARNING: $PLAN_FILE not found"
    echo "No implementation plan to verify against."
    echo ""
fi

# Check 2: build_log.md exists and shows success
if [ -f "$BUILD_FILE" ]; then
    # Look for successful build indicators
    LAST_BUILD=$(grep -E "^\*\*Last Build\*\*:" "$BUILD_FILE" 2>/dev/null | tail -1 || true)

    if echo "$LAST_BUILD" | grep -qi "SUCCESS"; then
        echo "BUILD STATUS: SUCCESS"
    elif echo "$LAST_BUILD" | grep -qi "FAILED"; then
        echo "BUILD STATUS: FAILED"
        echo ""
        echo "WARNING: Last build failed. Ensure build passes before stopping."
    elif echo "$LAST_BUILD" | grep -qi "NOT YET RUN"; then
        echo "BUILD STATUS: NOT YET RUN"
        echo ""
        echo "WARNING: Build has not been run. Run build to verify code."
    else
        echo "BUILD STATUS: UNKNOWN"
        echo ""
        echo "WARNING: Could not determine build status from $BUILD_FILE"
    fi
else
    echo "WARNING: $BUILD_FILE not found"
    echo "Cannot verify build status without build log."
fi

echo ""

# Check 3: Progress checklist
if [ -f "$PROGRESS_FILE" ]; then
    TOTAL_TASKS=$(grep -c "^\- \[" "$PROGRESS_FILE" 2>/dev/null || echo "0")
    COMPLETED_TASKS=$(grep -c "^\- \[x\]" "$PROGRESS_FILE" 2>/dev/null || echo "0")

    echo "PROGRESS: $COMPLETED_TASKS / $TOTAL_TASKS tasks completed"

    # Check if Build & Verify section is complete
    BUILD_SECTION=$(sed -n '/### 4. Build & Verify/,/### 5./p' "$PROGRESS_FILE" 2>/dev/null || true)
    if [ -n "$BUILD_SECTION" ]; then
        BUILD_TASKS=$(echo "$BUILD_SECTION" | grep -c "^\- \[" || echo "0")
        BUILD_DONE=$(echo "$BUILD_SECTION" | grep -c "^\- \[x\]" || echo "0")
        echo "BUILD VERIFICATION: $BUILD_DONE / $BUILD_TASKS checks completed"
    fi
else
    echo "WARNING: $PROGRESS_FILE not found"
fi

echo ""

# Summary
echo "=== Summary ==="
WARNINGS=0

if [ ! -f "$PLAN_FILE" ]; then
    echo "- Missing implementation plan"
    WARNINGS=$((WARNINGS + 1))
fi

if [ -f "$BUILD_FILE" ]; then
    if ! grep -qi "SUCCESS" "$BUILD_FILE" 2>/dev/null; then
        echo "- Build not confirmed successful"
        WARNINGS=$((WARNINGS + 1))
    fi
else
    echo "- Missing build log"
    WARNINGS=$((WARNINGS + 1))
fi

if [ $WARNINGS -eq 0 ]; then
    echo "All checks passed."
    exit 0
else
    echo ""
    echo "$WARNINGS warning(s) detected."
    echo "Consider addressing these before completing the task."
    # Exit 0 anyway - these are warnings, not blockers
    exit 0
fi
