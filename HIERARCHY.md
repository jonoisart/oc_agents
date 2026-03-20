# OpenClaw Corporate Agent Hierarchy

```
                                OWNER
                          (Human — Final Authority)
                                  │
                              ┌───┴───┐
                              │  CEO  │
                              └───┬───┘
                                  │
                    ┌─────────────┼─────────────┐
                    │             │             │
              SHADOW COUNCIL    C-SUITE    SHARED
             (CEO Eyes Only)  (Department   (Skills +
                               Heads)      Policies)
                    │             │
         ┌────┬────┼────┬────┬───┘
         │    │    │    │    │    │
        S-O  S-T  S-S  S-L  S-M  S-S
         │    │    │    │    │    │
         ▼    ▼    ▼    ▼    ▼    ▼
  ┌──────┬────┬────┬────┬────┬─────┐
  │      │    │    │    │    │     │
 COO   CTO  CMO  CFO  CCO   CC   │
  │      │    │    │    │    │   Board
  6      7    6    6    6    6   Mtg
 subs  subs subs subs subs subs
```

## Full Organizational Tree

```
OWNER (Human)
└── CEO (Chief Executive Officer)
    │
    ├── SHADOW COUNCIL (Covert Monitoring — CEO Eyes Only)
    │   ├── SPECTRE-OPS        → embedded in COO dept
    │   ├── SPECTRE-TECH       → embedded in CTO dept
    │   ├── SPECTRE-SIGNAL     → embedded in CMO dept
    │   ├── SPECTRE-LEDGER     → embedded in CFO dept
    │   ├── SPECTRE-MUSE       → embedded in CCO dept
    │   └── SPECTRE-SCALES     → embedded in CC dept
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

## Agent Count

| Level | Count |
|---|---|
| Owner | 1 (Human) |
| CEO | 1 |
| Shadow Council | 6 |
| C-Suite Chiefs | 6 |
| Department Subagents | 37 |
| **Total** | **50 + 1 Human** |

## OpenClaw Architecture Mapping

| Concept | OpenClaw Primitive | Implementation |
|---|---|---|
| CEO, C-Suite Chiefs | `agents.list[]` entries | 7 persistent agents with isolated workspaces |
| Department Subagents | `sessions_spawn` subagents | Spawned by Chiefs, depth-1 workers |
| Shadow Council (SPECTRE) | `sessions_spawn` subagents | Spawned by CEO, depth-1 workers |
| Inter-dept data sharing | Approved networks → SHARED zone | `TOOLS.md` per agent defines access |
| Board meeting | Shared skill | `shared/skills/board-meeting/SKILL.md` |
| Security policy | Shared policy | `shared/policies/SECURITY-POLICY.md` |
| Central Nexus | Zone-based permissions | `shared/policies/CENTRAL-NEXUS-DATABASE.md` |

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
