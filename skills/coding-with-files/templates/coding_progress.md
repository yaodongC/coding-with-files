# Task: [Feature Name / Bug Fix]
<!--
  WHAT: Your task tracking checklist - shows exactly where you are in the workflow.
  WHY: Answers "What have I done?" and "What's next?" at a glance.
  WHEN: Create at start, update checkboxes as you complete each step.
-->

## Status
<!--
  WHAT: Quick status summary.
  WHY: At-a-glance understanding of task state.
-->
- **Mode**: [Planning / Execution / Verification]
- **Current Step**: [Brief description of what is happening now]

## Checklist

### 1. Planning & Design
<!--
  WHAT: Initial planning phase - understand requirements, create plan.
  WHY: "Measure twice, cut once" - planning prevents wasted effort.
-->
- [ ] Read and understand project context (CLAUDE.md, README)
- [ ] Create `implementation_plan.md` with detailed file changes
- [ ] **User Review**: Get approval on Implementation Plan (if significant changes)

### 2. Documentation
<!--
  WHAT: Ensure documentation is ready for the changes.
  WHY: Documentation often forgotten at end - do it as you go.
-->
- [ ] Check if `README.md` exists for the target package
- [ ] Draft updates for `README.md` (Topics, Params, Launch instructions)

### 3. Implementation
<!--
  WHAT: The actual coding work - one file at a time.
  WHY: Atomic changes make debugging easier if something breaks.
  PATTERN: Read file → Understand → Edit → Build → Verify → Next file
-->
- [ ] [Modify] `src/file1.cpp` - [Brief description]
- [ ] [Modify] `src/file2.cpp` - [Brief description]
- [ ] [New] `launch/node.launch` - Create launch file
- [ ] [Modify] `CMakeLists.txt` - Add dependencies

### 4. Build & Verify (The Loop)
<!--
  WHAT: Build verification after implementation.
  WHY: Code isn't "done" until it compiles and runs.
-->
- [ ] **Build Check**: Run `catkin build <package_name>`
- [ ] **Syntax Check**: Run `flake8` (Python) or check build output (C++)
- [ ] **Runtime Check**: Run `timeout 10s roslaunch <pkg> <file>`
- [ ] **Test Check**: Run `catkin test <package_name>`

### 5. Audit (Mandatory)
<!--
  WHAT: Independent audit against plan, progress, and build log.
  WHY: Ensures implementation matches intent and evidence.
-->
- [ ] Run auditor subagent to produce `implementation_audit.md`
- [ ] Review audit outcome and address any gaps

### 6. Finalization
<!--
  WHAT: Final cleanup and handoff.
  WHY: Ensure no loose ends before marking complete.
-->
- [ ] Commit `README.md` updates
- [ ] Delete temporary/debug files
- [ ] Notify User of completion

## Session Log
<!--
  WHAT: Chronological record of actions taken this session.
  WHY: Helps resume after breaks or context resets.
  WHEN: Update as you work through the task.
-->

### [DATE] - Session Start
- **Started:** [timestamp]
- **Actions taken:**
  -
- **Files modified:**
  -

## 5-Question Reboot Check
<!--
  WHAT: Five questions that verify your context is solid.
  WHY: If you can answer these, you can resume work effectively.
-->
| Question | Answer |
|----------|--------|
| Where am I? | Phase X - [description] |
| Where am I going? | [Remaining phases] |
| What's the goal? | [goal statement from implementation_plan.md] |
| What have I learned? | [key findings] |
| What have I done? | [completed steps] |

---
*Update checkboxes as you complete each step. Mark phase complete only when ALL items are checked.*
