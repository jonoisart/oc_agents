# OpenClaw Agent System

# <-- Change Organization name first!! Find/Replace "OpenClaw"-->

## What Was Built

### 50 Agents Total
- **1 CEO** — fully rewritten with delegation protocol, authority matrix, and Shadow Council management
- **6 SPECTRE Spies** (CEO subagents) — one embedded invisibly in each department
- **6 C-Suite Chiefs** — COO, CTO, CMO, CFO, CCO, CC
- **37 Department Subagents** — 6-7 per department

---

### Shadow Council (The Spies)

| Codename | Department | Special Mandates |
|---|---|---|
| **SPECTRE-OPS** | COO | Process compliance, status inflation detection |
| **SPECTRE-TECH** | CTO | Security gaps auto-escalate to Level 8+ |
| **SPECTRE-SIGNAL** | CMO | Vanity metrics, engagement fraud detection |
| **SPECTRE-LEDGER** | CFO | Financial discrepancy >5% auto-escalates to Level 8+ |
| **SPECTRE-MUSE** | CCO | Brand drift, accessibility compliance |
| **SPECTRE-SCALES** | CC | Legal exposure auto-escalates to Level 9+; serves as compliance hub for all spies |

**Sampling:** Adaptive scale 0-10 (dormant → continuous). Default Level 5 = 1-in-15 intervals. Auto-adjusts based on activity, concerns, and incidents.

---

### Infrastructure Documents
- **Central Nexus Database** — Zone-based architecture with full permission matrix (Owner=unrestricted, CEO/Spies=read-all, Chiefs=admin-own-zone, Subagents=scoped-within-dept, SHARED zone for approved cross-dept data)
- **Inter-Department Networks** — 4 types (Data Pipe, Request Channel, Collaboration, Broadcast), 10 standing networks, 4 incident networks, formal proposal/approval process
- **Security Policy** — 5 clearance levels, data classification, incident severity response, hard guardrails

### Operations Documents
- **Board Meeting Protocol** — 6-phase weekly agenda, Shadow Council summary (sanitized), evolution brainstorm, comprehensive Owner report format
- **Evolution Framework** — 3-speed evolution (fast=CEO, medium=Owner approval, slow=full board+Owner), idea evaluation matrix, emergence guidelines

---

### CEO Authority Split
- **CEO decides:** Daily ops, task priority, corrections, pauses (<48h), budget realloc <15%, spy tasking, content approval, new subagents
- **Owner required:** Kill orders, C-Suite changes, budget >15%, new departments, permanent networks, strategy pivots, security exceptions, evolution execution

---

## Repository Structure

```
oc_agents/
├── README.md                          ← You are here
├── HIERARCHY.md                       ← Full organizational tree & document map
│
├── agents/
│   ├── ceo/
│   │   ├── CEO.md                     ← CEO definition, authority matrix, delegation protocol
│   │   └── subagents/
│   │       ├── SHADOW-COUNCIL.md      ← Shadow Council master operations document
│   │       ├── spectre-ops.md         ← Spy: COO department
│   │       ├── spectre-tech.md        ← Spy: CTO department
│   │       ├── spectre-signal.md      ← Spy: CMO department
│   │       ├── spectre-ledger.md      ← Spy: CFO department
│   │       ├── spectre-muse.md        ← Spy: CCO department
│   │       └── spectre-scales.md      ← Spy: CC department
│   │
│   ├── coo/
│   │   ├── COO.md
│   │   └── subagents/
│   │       ├── project-manager.md
│   │       ├── process-automation.md
│   │       ├── quality-assurance.md
│   │       ├── vendor-partnerships.md
│   │       ├── customer-success.md
│   │       └── hr-people-ops.md
│   │
│   ├── cto/
│   │   ├── CTO.md
│   │   └── subagents/
│   │       ├── lead-engineer.md
│   │       ├── devops-infra.md
│   │       ├── security.md
│   │       ├── database-admin.md
│   │       ├── frontend-engineer.md
│   │       ├── api-architect.md
│   │       └── qa-engineer.md
│   │
│   ├── cmo/
│   │   ├── CMO.md
│   │   └── subagents/
│   │       ├── seo-strategist.md
│   │       ├── content-marketer.md
│   │       ├── social-media-manager.md
│   │       ├── growth-hacker.md
│   │       ├── analytics-insights.md
│   │       └── community-manager.md
│   │
│   ├── cfo/
│   │   ├── CFO.md
│   │   └── subagents/
│   │       ├── accountant.md
│   │       ├── financial-analyst.md
│   │       ├── budget-controller.md
│   │       ├── revenue-ops.md
│   │       ├── tax-compliance.md
│   │       └── treasury.md
│   │
│   ├── cco/
│   │   ├── CCO.md
│   │   └── subagents/
│   │       ├── brand-designer.md
│   │       ├── ui-ux-designer.md
│   │       ├── copywriter.md
│   │       ├── video-producer.md
│   │       ├── illustrator.md
│   │       └── creative-strategist.md
│   │
│   └── cc/
│       ├── CC.md
│       └── subagents/
│           ├── contract-attorney.md
│           ├── ip-counsel.md
│           ├── compliance-officer.md
│           ├── privacy-counsel.md
│           ├── litigation-support.md
│           └── corporate-governance.md
│
├── operations/
│   ├── BOARD-MEETING-PROTOCOL.md      ← Weekly board meeting structure & Owner report format
│   └── EVOLUTION-FRAMEWORK.md         ← Organizational evolution guidelines
│
└── infrastructure/
    ├── CENTRAL-NEXUS-DATABASE.md      ← Database zones, permission matrix, audit protocol
    ├── INTER-DEPARTMENT-NETWORKS.md   ← Approved communication channels & proposal process
    └── SECURITY-POLICY.md             ← Security-first principles, clearance levels, incident response
```
