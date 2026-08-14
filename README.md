# OpenClaw Agent System

OpenClaw-native corporate agent hierarchy for openclaw.to — 44 AI agents organized as a security-first autonomous organization.

## Architecture

Built for the [OpenClaw multi-agent framework](https://docs.openclaw.ai/concepts/multi-agent). Each persistent agent is a workspace directory with standard OpenClaw files (SOUL.md, AGENTS.md, IDENTITY.md, TOOLS.md, HEARTBEAT.md, MEMORY.md). Agents are registered in `openclaw.json` and communicate through approved inter-department networks.

## What Was Built

### 44 Agents Total

- **1 CEO** — top-level orchestrator with delegation protocol and authority matrix
- **6 C-Suite Chiefs** — COO, CTO, CMO, CFO, CCO, CC
- **37 Department Subagents** — 6-7 per department, spawned by their chief

The CEO holds no standing subagent roster. It delegates to the six chiefs through
agent-to-agent messaging; each chief spawns its own department subagents via
`sessions_spawn`.

### Infrastructure

- **Central Nexus Database** — Zone-based architecture with permission matrix (Owner=unrestricted, CEO=read-all, Chiefs=admin-own-zone, Subagents=scoped)
- **Inter-Department Networks** — 4 types (Data Pipe, Request Channel, Collaboration, Broadcast), 10 standing + 4 incident networks
- **Security Policy** — 5 clearance levels (0-4), data classification, incident response, hard guardrails

### Operations

- **Board Meeting Protocol** — 6-phase weekly agenda with comprehensive Owner report
- **Evolution Framework** — 3-speed evolution (fast=CEO, medium=Owner, slow=Board+Owner)

### CEO Authority Split

- **CEO decides:** Daily ops, corrections, pauses (<48h), budget realloc <15%, new subagents, investigations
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
│   │   ├── AGENTS.md                      # Delegation protocol, authority matrix
│   │   ├── IDENTITY.md                    # Agent metadata
│   │   ├── USER.md                        # Owner context
│   │   ├── TOOLS.md                       # Central Nexus access, network permissions
│   │   ├── HEARTBEAT.md                   # Recurring tasks (board meeting, reviews)
│   │   └── MEMORY.md                      # Long-term memory
│   │
│   ├── coo/                               # Same 6-file pattern, plus subagents/
│   │   ├── SOUL.md, AGENTS.md, IDENTITY.md, TOOLS.md, HEARTBEAT.md, MEMORY.md
│   │   └── subagents/                     # Definitions for this chief's spawned workers
│   │       ├── project-manager.md
│   │       ├── process-automation.md
│   │       └── ...
│   ├── cto/                               # 7 subagents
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
└── docs/                                  # Human reference (not injected into agents)
    ├── BOARD-MEETING-PROTOCOL.md
    └── EVOLUTION-FRAMEWORK.md
```

## Workspace File Conventions

Of the files in each workspace, these are OpenClaw primitives that the runtime
loads automatically: `AGENTS.md`, `SOUL.md`, `IDENTITY.md`, `USER.md`, `TOOLS.md`,
`HEARTBEAT.md`, `MEMORY.md`, and `skills/`.

`subagents/` is **this project's own convention**, not an OpenClaw primitive — the
runtime does not load it. Each chief's subagents are defined in
`workspaces/<chief>/subagents/<id>.md`, where `<id>` matches the spawn ID in that
chief's `AGENTS.md` Spawn Definitions block. Those files are reference material the
chief reads when composing a `sessions_spawn` prompt.

Because the workspace files are authored here rather than generated, the config sets
`agents.defaults.skipBootstrap: true` so OpenClaw does not seed its own bootstrap
files over them.

## OpenClaw Setup

Requires OpenClaw **2026.7.1-2** (latest stable) and Node `>=22.22.3 <23`,
`>=24.15.0 <25`, or `>=25.9.0`.

```bash
# Point OpenClaw at this repo's config
export OPENCLAW_CONFIG_PATH="$PWD/openclaw.json"

# Verify the config against the schema (expect: valid, no warnings)
openclaw config validate --json

# Confirm all 7 agents and their workspaces resolve
openclaw agents list

# Start gateway
openclaw gateway
```

Agent state (auth profiles, sessions, credentials) is written to
`~/.openclaw/agents/<id>/` and is deliberately kept out of this repo — see
`.gitignore`.

## Key Design Decisions

| Decision | Rationale |
|---|---|
| CEO on `claude-opus-4-8`, Chiefs on `claude-sonnet-5` | CEO needs highest reasoning for orchestration; Chiefs need fast execution |
| `maxSpawnDepth: 1` | Chiefs spawn department subagents as depth-1 leaf workers; no depth-2 nesting needed |
| `maxChildrenPerAgent: 7` | Sized to the largest department (CTO has 7 subagents); default is 5 |
| Agent-to-agent enabled for 7 agents only | C-Suite chiefs can communicate for board meetings; subagents isolated |
| SHARED zone for cross-dept data | Controlled data pipes instead of direct department access |
| Skills for shared workflows | Board meeting, status reports, evolution proposals are consistent across all agents |
| Subagent defs live in the chief's workspace | Keeps each department self-contained; spawn IDs map 1:1 to filenames |
| No `agentDir` override | Keeps auth profiles and session state in `~/.openclaw/`, out of version control |

Subagent limits (`maxSpawnDepth`, `maxChildrenPerAgent`, `maxConcurrent`) are only
settable at `agents.defaults.subagents` — the schema has no per-agent override for
them, so they apply org-wide.
