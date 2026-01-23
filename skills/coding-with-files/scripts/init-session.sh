#!/bin/bash
# Initialize coding planning files for a new session
# Usage: ./init-session.sh [feature-name]
#
# Creates:
#   - implementation_plan.md - Goals and file changes
#   - coding_progress.md - Task checklist
#   - build_log.md - Build output tracking
#   - implementation_audit.md - Independent audit output

set -e

FEATURE_NAME="${1:-feature}"
DATE=$(date +%Y-%m-%d)
TIME=$(date +%H:%M)

echo "Initializing coding files for: $FEATURE_NAME"
echo ""

# Create implementation_plan.md if it doesn't exist
if [ ! -f "implementation_plan.md" ]; then
    cat > implementation_plan.md << EOF
# Implementation Plan - $FEATURE_NAME

## Goal Description
[Provide a brief description of the problem, background context, and what the change accomplishes.]

## User Review Required
> [!IMPORTANT]
> [Document critical items, breaking changes, or significant design decisions here. If none, write "None".]

## Current Phase
Phase 1

## Proposed Changes

### [Component Name]

#### [MODIFY] [file.cpp](file:///path/to/file.cpp)
- [ ] [Description of specific change]

#### [NEW] [new_file.cpp](file:///path/to/new_file.cpp)
- [ ] [Description of purpose]

## Key Questions
1. [Question to answer]
2. [Question to answer]

## Decisions Made
| Decision | Rationale |
|----------|-----------|
|          |           |

## Verification Plan

### Automated Tests
- Command: \`catkin build <package_name>\` (Build Verification)
- Command: \`catkin test <package_name>\` (Unit Tests)
- Command: \`timeout 10s roslaunch <pkg> <file>\` (Dry Run)

### Manual Verification
- [ ] [Step 1: Description of manual test]
- [ ] [Step 2: Expected observation]

## Notes
- Update phase status as you progress
- Re-read this plan before major decisions
- Log ALL errors - they help avoid repetition
EOF
    echo "  Created implementation_plan.md"
else
    echo "  implementation_plan.md already exists, skipping"
fi

# Create coding_progress.md if it doesn't exist
if [ ! -f "coding_progress.md" ]; then
    cat > coding_progress.md << EOF
# Task: $FEATURE_NAME

## Status
- **Mode**: Planning
- **Current Step**: Initial setup

## Checklist

### 1. Planning & Design
- [ ] Read and understand project context
- [ ] Create implementation_plan.md with detailed file changes
- [ ] **User Review**: Get approval on Implementation Plan

### 2. Documentation
- [ ] Check if README.md exists for the target package
- [ ] Draft updates for README.md

### 3. Implementation
- [ ] [Modify] \`src/file1.cpp\` - [Brief description]
- [ ] [Modify] \`CMakeLists.txt\` - Add dependencies

### 4. Build & Verify
- [ ] **Build Check**: Run \`catkin build <package_name>\`
- [ ] **Runtime Check**: Run \`timeout 10s roslaunch <pkg> <file>\`
- [ ] **Test Check**: Run \`catkin test <package_name>\`

### 5. Audit (Mandatory)
- [ ] Run auditor subagent to produce `implementation_audit.md`
- [ ] Review audit outcome and address any gaps

### 6. Finalization
- [ ] Commit README.md updates
- [ ] Notify User of completion

## Session Log

### $DATE - Session Start
- **Started:** $TIME
- **Actions taken:**
  -
- **Files modified:**
  -

## 5-Question Reboot Check
| Question | Answer |
|----------|--------|
| Where am I? | Phase 1 - Planning |
| Where am I going? | Implementation |
| What's the goal? | [from implementation_plan.md] |
| What have I learned? | [key findings] |
| What have I done? | Initial setup |
EOF
    echo "  Created coding_progress.md"
else
    echo "  coding_progress.md already exists, skipping"
fi

# Create build_log.md if it doesn't exist
if [ ! -f "build_log.md" ]; then
    cat > build_log.md << EOF
# Build Log

## Build Configuration
- **Build System**: catkin
- **Build Command**: \`catkin build <package_name> -DCMAKE_BUILD_TYPE=Release\`
- **Test Command**: \`catkin test <package_name>\`
- **Workspace**: \`$(pwd)\`

## Build Attempts

### Attempt 1 - $DATE $TIME
- **Command**: \`catkin build <package_name>\`
- **Result**: [PENDING]
- **Output Summary**:
\`\`\`
[Build not yet run]
\`\`\`
- **Issues Found**: [None]
- **Action Taken**: [None]

## Error Reference
| Error | File:Line | Attempt | Resolution |
|-------|-----------|---------|------------|
| | | | |

## Current Build Status
- **Last Build**: [NOT YET RUN]
- **Last Build Time**: -
- **Outstanding Issues**: [None]
EOF
    echo "  Created build_log.md"
else
    echo "  build_log.md already exists, skipping"
fi

# Create implementation_audit.md if it doesn't exist
if [ ! -f "implementation_audit.md" ]; then
    cat > implementation_audit.md << EOF
# Implementation Audit - $FEATURE_NAME

## Audit Scope
- **Target Change**: $FEATURE_NAME
- **Repo / Branch**: [name / branch]
- **Commit / PR**: [sha / link]
- **Auditor**: [agent or person]
- **Audit Date**: [YYYY-MM-DD]

## Inputs Reviewed
- implementation_plan.md
- coding_progress.md
- build_log.md

## Audit Summary
- **Plan Alignment**: [PASS / PARTIAL / FAIL]
- **Progress Consistency**: [PASS / PARTIAL / FAIL]
- **Build Verification**: [PASS / PARTIAL / FAIL]
- **Overall Status**: [APPROVE / NEEDS CHANGES]

## Plan vs Implementation
| Planned Change | Implemented? | Evidence (file/line or commit) | Notes |
|---------------|--------------|-------------------------------|-------|
| [Change 1] | [Yes/No/Partial] | [path:line] | |

## Progress Checklist Validation
| Checklist Item | Marked Done? | Verified? | Notes |
|----------------|--------------|-----------|-------|
| [Item 1] | [Yes/No] | [Yes/No] | |

## Build & Test Evidence
| Command | Result | Evidence (log excerpt) | Notes |
|---------|--------|-----------------------|-------|
| [Build command] | [PASS/FAIL] | [attempt # / excerpt] | |

## Gaps and Risks
1. [Gap or risk]

## Recommendations
1. [Recommendation]

## Approval Decision
- **Decision**: [APPROVED / NOT APPROVED]
- **Rationale**: [Short rationale]
EOF
    echo "  Created implementation_audit.md"
else
    echo "  implementation_audit.md already exists, skipping"
fi

echo ""
echo "Coding files initialized!"
echo "Files: implementation_plan.md, coding_progress.md, build_log.md, implementation_audit.md"
echo ""
echo "Next steps:"
echo "  1. Fill in implementation_plan.md with your goals"
echo "  2. Update coding_progress.md checklist as you work"
echo "  3. Log all builds in build_log.md"
echo "  4. Run auditor to fill implementation_audit.md"
