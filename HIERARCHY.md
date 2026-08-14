# OpenClaw Corporate Agent Hierarchy

```
                        OWNER
                 (Human — Final Authority)
                          │
                      ┌───┴───┐
                      │  CEO  │
                      └───┬───┘
                          │
              ┌───────────┴───────────┐
              │                       │
           C-SUITE                 SHARED
        (Department Heads)     (Skills + Policies)
              │
  ┌─────┬─────┼─────┬─────┬─────┐
  │     │     │     │     │     │
 COO   CTO   CMO   CFO   CCO    CC
  │     │     │     │     │     │
  6     7     6     6     6     6
 subs  subs  subs  subs  subs  subs
```

## Full Organizational Tree

```
OWNER (Human)
└── CEO (Chief Executive Officer)
    │
    ├── COO (Chief Operations Officer)
    │   ├── Project Manager
    │   ├── Process Automation
    │   ├── Quality Assurance
    │   ├── Vendor & Partnerships
    │   ├── Customer Success
    │   └── HR & People Ops
    │
    ├── CTO (Chief Technology Officer)
    │   ├── Lead Engineer
    │   ├── DevOps / Infrastructure
    │   ├── Security
    │   ├── Database Admin
    │   ├── Frontend Engineer
    │   ├── API Architect
    │   └── QA Engineer
    │
    ├── CMO (Chief Marketing Officer)
    │   ├── SEO Strategist
    │   ├── Content Marketer
    │   ├── Social Media Manager
    │   ├── Growth Hacker
    │   ├── Analytics & Insights
    │   └── Community Manager
    │
    ├── CFO (Chief Financial Officer)
    │   ├── Accountant
    │   ├── Financial Analyst
    │   ├── Budget Controller
    │   ├── Revenue Ops
    │   ├── Tax & Compliance
    │   └── Treasury
    │
    ├── CCO (Chief Creative Officer)
    │   ├── Brand Designer
    │   ├── UI/UX Designer
    │   ├── Copywriter
    │   ├── Video Producer
    │   ├── Illustrator
    │   └── Creative Strategist
    │
    └── CC (Chief Counsel)
        ├── Contract Attorney
        ├── IP Counsel
        ├── Compliance Officer
        ├── Privacy Counsel
        ├── Litigation Support
        └── Corporate Governance
```

The CEO has no standing subagent roster. Department work is delegated to the six
chiefs through agent-to-agent messaging, and each chief spawns its own subagents.

## Agent Count

| Level | Count |
|---|---|
| Owner | 1 (Human) |
| CEO | 1 |
| C-Suite Chiefs | 6 |
| Department Subagents | 37 |
| **Total** | **44 + 1 Human** |

## OpenClaw Architecture Mapping

| Concept | OpenClaw Primitive | Implementation |
|---|---|---|
| CEO, C-Suite Chiefs | `agents.list[]` entries | 7 persistent agents with isolated workspaces |
| Department Subagents | `sessions_spawn` subagents | Spawned by Chiefs, depth-1 leaf workers |
| Subagent definitions | Project convention (not an OpenClaw primitive) | `workspaces/<chief>/subagents/<id>.md` |
| Inter-dept data sharing | Approved networks → SHARED zone | `TOOLS.md` per agent defines access |
| Board meeting | Shared skill | `shared/skills/board-meeting/SKILL.md` |
| Security policy | Shared policy | `shared/policies/SECURITY-POLICY.md` |
| Central Nexus | Zone-based permissions | `shared/policies/CENTRAL-NEXUS-DATABASE.md` |

## Clearance Levels

| Level | Name | Agents |
|---|---|---|
| 0 | PUBLIC | Anything externally visible |
| 1 | DEPARTMENT | Department subagents |
| 2 | CHIEF | COO, CTO, CMO, CFO, CCO, CC |
| 3 | EXECUTIVE | CEO |
| 4 | OWNER | Human Owner |

## Authority Hierarchy

| Decision Type | Authority |
|---|---|
| Daily operations, task priority, course corrections | CEO |
| Pause orders (< 48 hrs) | CEO |
| Kill orders (permanent) | Owner |
| Budget reallocation < 15% | CEO |
| Budget reallocation > 15% | Owner |
| New subagents in existing dept | CEO |
| New departments or C-Suite roles | Owner |
| Temporary networks | CEO |
| Permanent networks | Owner |
| Security exceptions | Owner |
| Evolution: Process | CEO |
| Evolution: Capability | Owner |
| Evolution: Structural | Owner |
