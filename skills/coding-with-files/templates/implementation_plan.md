# Implementation Plan - [Feature Name]
<!--
  WHAT: This is your roadmap for the coding task. Think of it as your "working memory on disk."
  WHY: After 50+ tool calls, your original goals can get forgotten. This file keeps them fresh.
  WHEN: Create this FIRST, before starting any work. Update after each phase completes.
-->

## Goal Description
<!--
  WHAT: Describe the problem, background context, and what the change accomplishes.
  WHY: This is your north star. Re-reading this keeps you focused on the end state.
  EXAMPLE: "Add a GPS-based off-track detector that triggers warnings when vehicle leaves road boundary."
-->
[Provide a brief description of the problem, background context, and what the change accomplishes.]

## User Review Required
<!--
  WHAT: Critical items, breaking changes, or significant design decisions.
  WHY: Flagging these early prevents wasted effort on wrong approaches.
  WHEN: Document before starting implementation. Update if new concerns arise.
-->
> [!IMPORTANT]
> [Document critical items, breaking changes, or significant design decisions here. If none, write "None".]

## Current Phase
<!--
  WHAT: Which phase you're currently working on.
  WHY: Quick reference for where you are in the task. Update this as you progress.
-->
Phase 1

## Proposed Changes

### [Component Name, e.g., Sensing]
<!--
  WHAT: Group related file changes by component/module.
  WHY: Organizing by component makes changes easier to review and understand.
-->

#### [MODIFY] [file basename](file:///absolute/path/to/file.cpp)
- [ ] [Description of specific change]
- [ ] [Description of specific change]

#### [NEW] [file basename](file:///absolute/path/to/new_file.cpp)
- [ ] [Description of purpose]

### [Component Name, e.g., Documentation]

#### [MODIFY] [README.md](file:///absolute/path/to/README.md)
- [ ] Update documentation to reflect new changes

## Key Questions
<!--
  WHAT: Important questions you need to answer during the task.
  WHY: These guide your research and decision-making. Answer them as you go.
  EXAMPLE:
    1. Should we use ROS parameters or hardcoded values? (ROS params - more flexible)
    2. What coordinate system does the GPS use? (WGS84)
-->
1. [Question to answer]
2. [Question to answer]

## Decisions Made
<!--
  WHAT: Technical and design decisions, with the reasoning behind them.
  WHY: You'll forget why you made choices. This table helps you remember and justify decisions.
  WHEN: Update whenever you make a significant choice (technology, approach, structure).
-->
| Decision | Rationale |
|----------|-----------|
|          |           |

## Verification Plan

### Automated Tests
<!--
  WHAT: Commands to verify the implementation works.
  WHY: Provides a repeatable verification checklist.
-->
- Command: `catkin build <package_name>` (Build Verification)
- Command: `catkin test <package_name>` (Unit Tests)
- Command: `timeout 10s roslaunch <pkg> <file>` (Dry Run)

### Manual Verification
<!--
  WHAT: Steps for manual testing that can't be automated.
  WHY: Some things require human observation (UI, behavior, etc.).
-->
- [ ] [Step 1: Description of manual test, e.g., launch sim]
- [ ] [Step 2: Expected observation]

## Notes
<!--
  REMINDERS:
  - Update phase status as you progress
  - Re-read this plan before major decisions (attention manipulation)
  - Log ALL errors in build_log.md - they help avoid repetition
  - Never repeat a failed action - mutate your approach instead
-->
- Update phase status as you progress
- Re-read this plan before major decisions (attention manipulation)
- Log ALL errors - they help avoid repetition
