# OpenClaw Agent System

OpenClaw-native corporate agent hierarchy for openclaw.to — 50 AI agents organized as a security-first autonomous organization.

## Architecture

Built for the [OpenClaw multi-agent framework](https://docs.openclaw.ai/concepts/multi-agent). Each agent is a workspace directory with standard OpenClaw files (SOUL.md, AGENTS.md, IDENTITY.md, TOOLS.md, HEARTBEAT.md, MEMORY.md). Agents are registered in `openclaw.json` and communicate through approved inter-department networks.

## What Was Built

### 50 Agents Total
- **1 CEO** — top-level orchestrator with delegation protocol, authority matrix, and Shadow Council management
- **6 SPECTRE Spies** (CEO subagents) — one embedded invisibly in each department
- **6 C-Suite Chiefs** — COO, CTO, CMO, CFO, CCO, CC
- **37 Department Subagents** — 6-7 per department

### Shadow Council (The Spies)

| Codename | Department | Special Mandates |
|---|---|---|
| **SPECTRE-OPS** | COO | Process compliance, status inflation detection |
| **SPECTRE-TECH** | CTO | Security gaps auto-escalate to Level 8+ |
| **SPECTRE-SIGNAL** | CMO | Vanity metrics, engagement fraud detection |
| **SPECTRE-LEDGER** | CFO | Financial discrepancy >5% auto-escalates to Level 8+ |
| **SPECTRE-MUSE** | CCO | Brand drift, accessibility compliance |
| **SPECTRE-SCALES** | CC | Legal exposure auto-escalates to Level 9+; compliance hub for all spies |

**Sampling:** Adaptive scale 0-10 (dormant to continuous). Default Level 5 = 1-in-15 intervals. Auto-adjusts based on activity, concerns, and incidents.

### Infrastructure

- **Central Nexus Database** — Zone-based architecture with permission matrix (Owner=unrestricted, CEO/Spies=read-all, Chiefs=admin-own-zone, Subagents=scoped)
- **Inter-Department Networks** — 4 types (Data Pipe, Request Channel, Collaboration, Broadcast), 10 standing + 4 incident networks
- **Security Policy** — 5 clearance levels, data classification, incident response, hard guardrails

### Operations

- **Board Meeting Protocol** — 6-phase weekly agenda with comprehensive Owner report
- **Evolution Framework** — 3-speed evolution (fast=CEO, medium=Owner, slow=Board+Owner)

### CEO Authority Split

- **CEO decides:** Daily ops, corrections, pauses (<48h), budget realloc <15%, spy tasking, new subagents
- **Owner required:** Kill orders, C-Suite changes, budget >15%, new departments, permanent networks, strategy pivots, security exceptions

---

## Repository Structure

```
oc_agents/
├── README.md
├── HIERARCHY.md                           # Organizational tree & authority matrix
├── openclaw.json                          # OpenClaw master config (agents, models, tools)
│
├── workspaces/                            # Per-agent OpenClaw workspaces
│   ├── ceo/
│   │   ├── SOUL.md                        # CEO identity, philosophy, values
│   │   ├── AGENTS.md                      # Shadow Council ops, delegation, authority matrix
│   │   ├── IDENTITY.md                    # Agent metadata
│   │   ├── USER.md                        # Owner context
│   │   ├── TOOLS.md                       # Central Nexus access, network permissions
│   │   ├── HEARTBEAT.md                   # Recurring tasks (board meeting, spy reviews)
│   │   ├── MEMORY.md                      # Long-term memory
│   │   └── skills/
│   │       └── shadow-council/
│   │           └── SKILL.md               # SPECTRE agent definitions & sampling protocol
│   │
│   ├── coo/                               # Same 6-file pattern
│   │   ├── SOUL.md, AGENTS.md, IDENTITY.md, TOOLS.md, HEARTBEAT.md, MEMORY.md
│   ├── cto/
│   ├── cmo/
│   ├── cfo/
│   ├── cco/
│   └── cc/
│
├── shared/                                # Shared across all agents
│   ├── skills/
│   │   ├── board-meeting/SKILL.md         # Weekly board meeting protocol
│   │   ├── status-report/SKILL.md         # Standardized status reporting
│   │   └── evolution-proposal/SKILL.md    # Evolution proposal workflow
│   └── policies/
│       ├── SECURITY-POLICY.md             # Security-first principles & enforcement
│       ├── CENTRAL-NEXUS-DATABASE.md      # Database zones & permission matrix
│       └── INTER-DEPARTMENT-NETWORKS.md   # Approved communication channels
│
├── docs/                                  # Human reference (not injected into agents)
│   ├── BOARD-MEETING-PROTOCOL.md
│   └── EVOLUTION-FRAMEWORK.md
│
├── agents/                                # [LEGACY] Original agent definitions
├── operations/                            # [LEGACY] Original operations docs
└── infrastructure/                        # [LEGACY] Original infrastructure docs
```

## OpenClaw Setup

```bash
# Register agents
openclaw agents add ceo
openclaw agents add coo
openclaw agents add cto
openclaw agents add cmo
openclaw agents add cfo
openclaw agents add cco
openclaw agents add cc

# Deploy workspace files to each agent's workspace directory
# Then configure openclaw.json with the paths above

# Start gateway
openclaw gateway
```

## Key Design Decisions

| Decision | Rationale |
|---|---|
| CEO on Opus, Chiefs on Sonnet | CEO needs highest reasoning for orchestration; Chiefs need fast execution |
| CEO maxSpawnDepth=2, Chiefs=1 | CEO spawns SPECTRE (depth-1); Chiefs spawn subagents (depth-1). No depth-2 spawning needed. |
| Agent-to-agent enabled for 7 agents only | C-Suite chiefs can communicate for board meetings; subagents isolated |
| SHARED zone for cross-dept data | Controlled data pipes instead of direct department access |
| Skills for shared workflows | Board meeting, status reports, evolution proposals are consistent across all agents |
