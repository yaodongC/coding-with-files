# Implementation Audit - [Feature Name]
<!--
  WHAT: Independent review of implementation vs the three planning files.
  WHY: Ensures shipped code matches the intended plan, progress, and build verification.
  WHEN: After implementation and verification steps complete.
-->

## Audit Scope
<!--
  WHAT: Define what is being audited and the boundaries.
  WHY: Keeps the audit focused and reproducible.
-->
- **Target Change**: [Feature / Bug Fix]
- **Repo / Branch**: [name / branch]
- **Commit / PR**: [sha / link]
- **Auditor**: [agent or person]
- **Audit Date**: [YYYY-MM-DD]

## Inputs Reviewed
<!--
  WHAT: The three planning files and any supporting artifacts.
  WHY: Makes the audit traceable.
-->
- `implementation_plan.md` (last updated: [date])
- `coding_progress.md` (last updated: [date])
- `build_log.md` (last updated: [date])
- [Other docs or references]

## Audit Checklist
<!--
  WHAT: Minimal review steps.
  WHY: Ensures consistent audit coverage.
-->
- [ ] Read `implementation_plan.md`
- [ ] Read `coding_progress.md`
- [ ] Read `build_log.md`
- [ ] Inspect relevant code changes
- [ ] Populate all tables below with evidence

## Audit Summary
<!--
  WHAT: High-level outcome of the audit.
  WHY: Fast read for stakeholders.
-->
- **Plan Alignment**: [PASS / PARTIAL / FAIL]
- **Progress Consistency**: [PASS / PARTIAL / FAIL]
- **Build Verification**: [PASS / PARTIAL / FAIL]
- **Overall Status**: [APPROVE / NEEDS CHANGES]

## Plan vs Implementation
<!--
  WHAT: Check each planned change against actual code.
  WHY: Detects drift and missing work.
-->
| Planned Change | Implemented? | Evidence (file/line or commit) | Notes |
|---------------|--------------|-------------------------------|-------|
| [Change 1] | [Yes/No/Partial] | [path:line] | |
| [Change 2] | [Yes/No/Partial] | [path:line] | |

## Progress Checklist Validation
<!--
  WHAT: Verify coding_progress.md reflects reality.
  WHY: Ensures the checklist is truthful and complete.
-->
| Checklist Item | Marked Done? | Verified? | Notes |
|----------------|--------------|-----------|-------|
| [Item 1] | [Yes/No] | [Yes/No] | |
| [Item 2] | [Yes/No] | [Yes/No] | |

## Build & Test Evidence
<!--
  WHAT: Validate build_log.md entries and outcomes.
  WHY: Confirms verification actually happened.
-->
| Command | Result | Evidence (log excerpt) | Notes |
|---------|--------|-----------------------|-------|
| [Build command] | [PASS/FAIL] | [attempt # / excerpt] | |
| [Test command] | [PASS/FAIL] | [attempt # / excerpt] | |

## Evidence Index
<!--
  WHAT: Central list of evidence used in the audit.
  WHY: Makes verification traceable and fast to review.
-->
| Evidence Type | Location | Notes |
|---------------|----------|-------|
| Code | [path:line] | |
| Log | [build_log.md attempt #] | |

## Gaps and Risks
<!--
  WHAT: Deviations, missing steps, or potential issues.
  WHY: Captures what must be fixed before approval.
-->
1. [Gap or risk]
2. [Gap or risk]

## Recommendations
<!--
  WHAT: Concrete remediation steps.
  WHY: Actionable follow-ups for the implementer.
-->
1. [Recommendation]
2. [Recommendation]

## Approval Decision
<!--
  WHAT: Final audit decision.
  WHY: Clear closure.
-->
- **Decision**: [APPROVED / NOT APPROVED]
- **Rationale**: [Short rationale]

## 5-Question Reboot Check
<!--
  WHAT: Quick context reset for the auditor.
  WHY: Ensures audit scope and decisions remain clear.
-->
| Question | Answer |
|----------|--------|
| What am I auditing? | [feature/branch/commit] |
| What are my sources of truth? | [plan/progress/build log] |
| What evidence have I verified? | [paths/lines/logs] |
| What gaps or mismatches exist? | [list or none] |
| What is my final decision? | [APPROVED / NOT APPROVED + why] |

---
*Audit is complete when all gaps are resolved or explicitly accepted.*
