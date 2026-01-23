# Build Log
<!--
  WHAT: Record of all build attempts, errors, and resolutions.
  WHY: Prevents repeating the same mistakes. Tracks what works and what doesn't.
  WHEN: Update after EVERY build attempt, whether success or failure.
-->

## Build Configuration
<!--
  WHAT: Your build environment and commands.
  WHY: Quick reference for how to build, and helps debug environment issues.
-->
- **Build System**: [catkin / cmake / make / etc.]
- **Build Command**: `catkin build <package_name> -DCMAKE_BUILD_TYPE=Release`
- **Test Command**: `catkin test <package_name>`
- **Workspace**: `/path/to/workspace`

## Build Attempts
<!--
  WHAT: Chronological log of build attempts.
  WHY: Track progress and identify patterns in failures.
  WHEN: Add entry after each build attempt.
-->

### Attempt 1 - [DATE TIME]
- **Command**: `catkin build <package_name>`
- **Result**: [SUCCESS / FAILED]
- **Output Summary**:
```
[Paste key output or error messages here]
```
- **Issues Found**: [None / List issues]
- **Action Taken**: [What you did to fix it]

### Attempt 2 - [DATE TIME]
- **Command**:
- **Result**:
- **Output Summary**:
```

```
- **Issues Found**:
- **Action Taken**:

## Error Reference
<!--
  WHAT: Table of all errors encountered and their resolutions.
  WHY: Quick lookup for recurring errors. Learn from past mistakes.
  WHEN: Add entry whenever you encounter and resolve an error.
-->
| Error | File:Line | Attempt | Resolution |
|-------|-----------|---------|------------|
| undefined reference to 'foo' | src/node.cpp:42 | 1 | Added library to CMakeLists.txt target_link_libraries |
| missing header 'bar.h' | include/mod.h:5 | 2 | Added include directory to CMakeLists.txt |
| | | | |

## Common Fixes Reference
<!--
  WHAT: Quick reference for common build issues and solutions.
  WHY: Speed up fixing recurring problems.
-->

### C++/CMake Issues

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| `undefined reference to` | Missing library link | Add to `target_link_libraries()` |
| `file not found` (header) | Missing include path | Add to `include_directories()` |
| `no matching function` | Wrong argument types | Check function signature |
| `redefinition of` | Header included twice | Add `#pragma once` or include guards |

### ROS/Catkin Issues

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| `package not found` | Missing dependency | Add to `package.xml` and `CMakeLists.txt` |
| `msg/srv not found` | Message not generated | Check `add_message_files()` and dependencies |
| `node crashed immediately` | Missing ROS init | Ensure `ros::init()` called |
| `parameter not found` | Wrong param name | Check namespace and parameter name |

### Python Issues

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| `ModuleNotFoundError` | Missing package | `pip install <package>` |
| `SyntaxError` | Python version mismatch | Check shebang line |
| `IndentationError` | Mixed tabs/spaces | Convert to spaces |

## Test Results
<!--
  WHAT: Results from running tests.
  WHY: Track test coverage and failures.
-->
| Test Suite | Result | Notes |
|------------|--------|-------|
| `catkin test <pkg>` | [PASS/FAIL] | |
| `roslaunch dry-run` | [PASS/FAIL] | |
| | | |

## Current Build Status
<!--
  WHAT: Summary of current build state.
  WHY: Quick at-a-glance status check.
-->
- **Last Build**: [SUCCESS / FAILED]
- **Last Build Time**: [DATE TIME]
- **Outstanding Issues**: [None / List]

---
*Update after every build attempt. A task is NOT complete until build succeeds.*
