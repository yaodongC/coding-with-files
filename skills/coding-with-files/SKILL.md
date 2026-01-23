---
name: coding-with-files
version: "1.0.0"
description: Implements agentic coding workflow with file-based planning. Creates implementation_plan.md, coding_progress.md, build_log.md, and implementation_audit.md. Use when starting coding tasks, implementing features, fixing bugs, or any development work requiring >3 file changes.
user-invocable: true
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - WebFetch
  - WebSearch
hooks:
  SessionStart:
    - hooks:
        - type: command
          command: "echo '[coding-with-files] Ready. Auto-activates for coding tasks, or invoke manually with /coding-with-files'"
  PreToolUse:
    - matcher: "Write|Edit|Bash"
      hooks:
        - type: command
          command: "cat implementation_plan.md 2>/dev/null | head -40 || true"
  PostToolUse:
    - matcher: "Write|Edit"
      hooks:
        - type: command
          command: "echo '[coding-with-files] File modified. Update coding_progress.md and verify build if C++/ROS code.'"
  Stop:
    - hooks:
        - type: command
          command: "${CLAUDE_PLUGIN_ROOT}/scripts/verify-build.sh && ${CLAUDE_PLUGIN_ROOT}/scripts/verify-audit.sh"
---

# Coding with Files

Work like a professional developer: Use persistent markdown files as your "working memory on disk" while following the **Plan-Code-Build-Test** SDLC loop.

## Important: Where Files Go

When using this skill:

- **Templates** are stored in the skill directory at `${CLAUDE_PLUGIN_ROOT}/templates/`
- **Your coding files** (`implementation_plan.md`, `coding_progress.md`, `build_log.md`, `implementation_audit.md`) should be created in **your project directory**

| Location | What Goes There |
|----------|-----------------|
| Skill directory (`${CLAUDE_PLUGIN_ROOT}/`) | Templates, scripts, reference docs |
| Your project directory | `implementation_plan.md`, `coding_progress.md`, `build_log.md`, `implementation_audit.md` |

## Quick Start

Before ANY coding task:

1. **Create `implementation_plan.md`** in your project — Use [templates/implementation_plan.md](templates/implementation_plan.md)
2. **Create `coding_progress.md`** in your project — Use [templates/coding_progress.md](templates/coding_progress.md)
3. **Create `build_log.md`** in your project — Use [templates/build_log.md](templates/build_log.md)
4. **Create `implementation_audit.md`** in your project — Use [templates/implementation_audit.md](templates/implementation_audit.md)
5. **Re-read plan before making changes** — Refreshes goals in attention window
6. **Build and verify after each change** — Never consider code "done" until it compiles
7. **Run auditor at the end** — Produce an independent implementation audit

## The Agentic SDLC Loop

```
Plan → Code → Build → Test → (loop until done)

Context Window = RAM (volatile, limited)
Filesystem = Disk (persistent, unlimited)

→ All plans, progress, and findings get written to disk.
```

| SDLC Phase | Agentic Action | Critical Check |
|------------|----------------|----------------|
| **1. Requirements** | Read `implementation_plan.md` and User Request | Do I fully understand what to build? |
| **2. Design** | Update `implementation_plan.md` with detailed changes | Have I listed every file and step? |
| **3. Implementation** | Edit files, update `coding_progress.md` | Am I destroying existing logic? |
| **4. Documentation** | Check/Update `README.md` | Does it describe inputs/outputs/launch? |
| **5. Build** | **Run build command** | Did the build pass? |
| **6. Verification** | Static analysis + tests + dry run | Did I break the system? |
| **7. Audit** | Run auditor subagent | Does implementation match plan and evidence? |

## File Purposes

| File | Purpose | When to Update |
|------|---------|----------------|
| `implementation_plan.md` | Goals, file changes, decisions | Before starting, after each phase |
| `coding_progress.md` | Checklist, current step, phases | As you complete each task |
| `build_log.md` | Build output, errors, fixes | After every build attempt |
| `implementation_audit.md` | Independent audit vs plan/progress/build | After implementation and verification |

## Critical Rules

### 1. Create Plan First
Never start coding without `implementation_plan.md`. Non-negotiable.

### 2. Atomic Changes
Edit ONE file at a time. Build. Verify. Then move to the next.
```
if editing_multiple_files:
    for each_file:
        edit(file)
        build()
        verify()
```

### 3. Read Before Code
Before editing any file, READ IT FIRST. Understand existing code before modifying.

### 4. Build After Every Change
For C++/ROS code, always run the build:
```bash
catkin build <package_name> -DCMAKE_BUILD_TYPE=Release
```

### 5. Log ALL Errors
Every error goes in `build_log.md`. This prevents repetition.

| Error | Attempt | Resolution |
|-------|---------|------------|
| undefined reference to 'foo' | 1 | Added missing library to CMakeLists.txt |
| missing header | 2 | Added include directive |

### 6. Self-Correction
If a build fails, **fix it yourself**. Do not ask the user to fix compile errors you created.

### 7. Mandatory Audit
Run the auditor subagent at the end and produce `implementation_audit.md` before completing the task.

## The Build-Verify Loop

### Phase 1: Pre-Commit Checks (Static Analysis)

**Python:**
```bash
python3 -m py_compile scripts/my_script.py
flake8 scripts/my_script.py  # if available
```

**C++:**
- Syntactic correctness checked during build
- Style checked via `clang-format` (if configured)

### Phase 2: Build (Compilation)

**ROS/Catkin:**
```bash
catkin build <package_name> -DCMAKE_BUILD_TYPE=Release
```

**General CMake:**
```bash
mkdir -p build && cd build && cmake .. && make
```

**If Build Fails:**
1. Read error message carefully
2. Identify file and line number
3. Fix the code
4. Re-run build
5. Log error and resolution in `build_log.md`

### Phase 3: Runtime Verification

**Unit Tests:**
```bash
catkin test <package_name>
# or
ctest --test-dir build
```

**Dry Run (Sanity Check):**
```bash
# Launch for 10 seconds then kill
timeout 10s roslaunch <package_name> <launch_file>
```

### Phase 4: Documentation Check

- Does `README.md` exist for the package?
- Does it list:
  - Subscribed/Published Topics
  - Parameters
  - Launch instructions

## The 3-Strike Error Protocol

```
ATTEMPT 1: Diagnose & Fix
  → Read error carefully
  → Identify root cause
  → Apply targeted fix

ATTEMPT 2: Alternative Approach
  → Same error? Try different method
  → Different tool? Different library?
  → NEVER repeat exact same failing action

ATTEMPT 3: Broader Rethink
  → Question assumptions
  → Search for solutions
  → Consider updating the plan

AFTER 3 FAILURES: Escalate to User
  → Explain what you tried
  → Share the specific error
  → Ask for guidance
```

## Read vs Write Decision Matrix

| Situation | Action | Reason |
|-----------|--------|--------|
| Starting to edit a file | Read it FIRST | Must understand before modifying |
| Just wrote a file | DON'T read | Content still in context |
| Build failed | Read error, fix code | Need current state to fix |
| Starting new phase | Read plan/progress | Re-orient if context stale |
| Resuming after gap | Read all files | Recover state |

## When to Use This Skill

**Use for:**
- Feature implementation (3+ file changes)
- Bug fixes requiring investigation
- Refactoring tasks
- ROS node development
- Any coding requiring build verification

**Skip for:**
- Single-line fixes
- Quick config changes
- Non-code tasks (research, docs only)

## Templates

Copy these templates to your project directory:

- [templates/implementation_plan.md](templates/implementation_plan.md) — Goals and file changes
- [templates/coding_progress.md](templates/coding_progress.md) — Task checklist
- [templates/build_log.md](templates/build_log.md) — Build output tracking
- [templates/implementation_audit.md](templates/implementation_audit.md) — Independent audit output

## Scripts

Helper scripts for automation:

- `scripts/init-session.sh` — Initialize all planning files
- `scripts/verify-build.sh` — Check if build passes before stopping
- `scripts/verify-audit.sh` — Check if audit is present and approved

## Anti-Patterns

| Don't | Do Instead |
|-------|------------|
| Edit code without reading it first | Read file, understand, then edit |
| Edit 10 files then build | Edit 1 file, build, verify, repeat |
| Ignore build errors | Log and fix every error |
| Ask user to fix your compile errors | Self-correct until build passes |
| Start coding immediately | Create implementation_plan.md FIRST |
| Repeat failed actions | Track attempts, mutate approach |
| Create files in skill directory | Create files in your project |
