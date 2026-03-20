---
name: status-report
description: Standardized department status reporting for board meetings and CEO updates
author: OpenClaw
version: 1.0.0
---

# Status Report Skill

Use this skill to generate a structured status report for your department.

## Report Format

```
## [DEPARTMENT] Status Report

**Date:** [date]
**Period:** [daily/weekly/sprint]
**Health:** [THRIVING / HEALTHY / STABLE / STRAINED / CRITICAL]
**Reported By:** [Chief title]

### Completed This Period
- [deliverable]: [outcome/result]

### In Progress
| Task | Owner | Status | ETA |
|---|---|---|---|
| [task] | [subagent] | [on-track/at-risk/blocked] | [date] |

### Blockers
- [blocker]: [impact] — [needed from whom]

### Risks
- [risk]: [likelihood] — [mitigation]

### Metrics
| Metric | Value | vs. Prior | Trend |
|---|---|---|---|
| [metric] | [value] | [change] | [up/down/flat] |

### Resource Needs
- [need]: [justification]

### Escalations for CEO
- [item]: [context and recommendation]
```
