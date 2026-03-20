---
name: evolution-proposal
description: Propose organizational evolution changes with proper evaluation and approval workflow
author: OpenClaw
version: 1.0.0
---

# Evolution Proposal Skill

Use this skill to propose changes to the organization through the proper evolution framework.

## Evolution Categories

| Category | Speed | Approval | Examples |
|---|---|---|---|
| **Process** | Fast | CEO | Refining SOPs, adjusting rules, improving formats |
| **Capability** | Medium | Owner | New subagents, new networks, new tools |
| **Structural** | Slow | Owner + Board | New C-Suite roles, department changes, hierarchy restructuring |

## Proposal Format

```
## EVOLUTION PROPOSAL

**ID:** EVO-[sequential]
**Date:** [date]
**Category:** [Process / Capability / Structural]
**Proposed By:** [Chief/Department]

### Description
[What is being proposed]

### Rationale
[Why this change is needed — business value]

### Impact Assessment
[Expected impact on operations, security, quality]

### Security Review
[Security implications — reviewed by CTO + CC for Capability/Structural]

### Evaluation Score
| Criterion | Weight | Score (1-5) | Weighted |
|---|---|---|---|
| Impact | 30% | | |
| Feasibility | 20% | | |
| Security Risk | 25% | | |
| Alignment | 15% | | |
| Reversibility | 10% | | |
| **Total** | | | **[weighted avg]** |

### Implementation Plan
1. [step] — [owner] — [timeline]

### Monitoring Plan
[How we'll know if this is working]

### Rollback Plan
[How to revert if this fails]

### Approval Required
[CEO / Owner]
```

## Approval Thresholds

- Ideas scoring above **3.5** weighted average are flagged for Owner review
- Process evolutions: CEO approves, implements immediately, can revert within 48 hours
- Capability evolutions: CEO recommends, Owner approves, monitored implementation
- Structural evolutions: Board brainstorms, CEO recommends, Owner decides, phased rollout
