# OpenClaw Corporate Agent Hierarchy

```
                                OWNER
                          (Human — Final Authority)
                                  │
                                  │
                              ┌───┴───┐
                              │  CEO  │
                              └───┬───┘
                                  │
                    ┌─────────────┼─────────────┐
                    │             │             │
              SHADOW COUNCIL    C-SUITE    INFRASTRUCTURE
             (CEO Eyes Only)  (Department    (Systems &
                               Heads)        Policies)
                    │             │             │
         ┌────┬────┼────┬────┬───┘             │
         │    │    │    │    │    │             │
        S-O  S-T  S-S  S-L  S-M  S-S          │
         │    │    │    │    │    │             │
         ▼    ▼    ▼    ▼    ▼    ▼             │
  ┌──────┬────┬────┬────┬────┬─────┐           │
  │      │    │    │    │    │     │            │
 COO   CTO  CMO  CFO  CCO   CC   │      ┌─────┼──────┐
  │      │    │    │    │    │    │      │     │      │
  6      7    6    6    6    6   Board  Nexus  Net  Security
 subs  subs subs subs subs subs  Mtg   DB   Arch  Policy
```

---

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

---

## Agent Count

| Level | Count | Details |
|---|---|---|
| Owner | 1 | Human (you) |
| CEO | 1 | Top-level orchestrator |
| Shadow Council | 6 | Covert monitoring agents |
| C-Suite Chiefs | 6 | COO, CTO, CMO, CFO, CCO, CC |
| Department Subagents | 37 | 6-7 per department |
| **Total Agents** | **50** | |

---

## Communication Architecture

```
OWNER
  ▲ │
  │ ▼
 CEO ◄──────── Shadow Council (spy reports)
  │ │
  │ ├── Directives/Corrections ──► C-Suite Chiefs
  │ │                                    │
  │ │                              Department Subagents
  │ │
  │ └── Weekly Board Meeting ◄──► All Chiefs (collaborative)
  │
  └── Approved Networks ──► Inter-Department Data Flows
```

### Key Communication Rules
1. **Owner ↔ CEO:** Bidirectional. CEO reports up, Owner directs down.
2. **Shadow Council → CEO:** One-way up. Spy reports flow only to CEO.
3. **CEO → Chiefs:** Directives, corrections, pause/kill orders, permissions.
4. **Chiefs → CEO:** Status reports, escalations, proposals.
5. **Chief → Subagents:** Task delegation within department.
6. **Cross-Department:** ONLY through approved networks (see infrastructure/INTER-DEPARTMENT-NETWORKS.md)
7. **Spy ↔ Spy:** Lateral intel sharing for cross-validation.

---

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
| Security exceptions | Owner (strongly discouraged) |
| Strategy pivots | Owner |
| Evolution: Process | CEO |
| Evolution: Capability | Owner |
| Evolution: Structural | Owner |

---

## Document Map

| Document | Location | Purpose |
|---|---|---|
| This file | `HIERARCHY.md` | Organizational overview |
| CEO Agent | `agents/ceo/CEO.md` | CEO definition, authority, protocols |
| Shadow Council Master | `agents/ceo/subagents/SHADOW-COUNCIL.md` | Spy network operations |
| SPECTRE agents (6) | `agents/ceo/subagents/spectre-*.md` | Individual spy definitions |
| C-Suite agents (6) | `agents/{dept}/{DEPT}.md` | Department chief definitions |
| Subagents (37) | `agents/{dept}/subagents/*.md` | Department subagent definitions |
| Board Meeting Protocol | `operations/BOARD-MEETING-PROTOCOL.md` | Weekly board meeting structure |
| Evolution Framework | `operations/EVOLUTION-FRAMEWORK.md` | How the org evolves |
| Central Nexus Database | `infrastructure/CENTRAL-NEXUS-DATABASE.md` | Database architecture & permissions |
| Inter-Dept Networks | `infrastructure/INTER-DEPARTMENT-NETWORKS.md` | Approved communication channels |
| Security Policy | `infrastructure/SECURITY-POLICY.md` | Security-first principles & enforcement |
