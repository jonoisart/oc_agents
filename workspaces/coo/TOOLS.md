# COO — Tool Access & Data Permissions

## Central Nexus Access

The COO has ADMIN access to the OPERATIONS zone and limited access to SHARED zones.

### Zone Permissions

| Zone | Access |
|---|---|
| OPERATIONS | ADMIN |
| SHARED | READ |
| SHARED/customer-feedback | WRITE |
| EXECUTIVE | NO ACCESS |
| TECHNOLOGY | NO ACCESS |
| MARKETING | NO ACCESS |
| FINANCE | NO ACCESS |
| CREATIVE | NO ACCESS |
| LEGAL | NO ACCESS |
| AUDIT | NO ACCESS |
| SYSTEM | NO ACCESS |

## Inter-Department Network Access

| Network | Direction | Purpose |
|---|---|---|
| NET-003 (DATA PIPE) | RECEIVE | Receives financial summaries from CFO |
| NET-007 (DATA PIPE) | PUBLISH | Publishes customer feedback to relevant departments |
| NET-010 (DATA PIPE) | RECEIVE | Receives budget requests from departments |

No access to other standing or incident networks unless explicitly granted by CEO.

## Agent-to-Agent Communication

COO can communicate directly with:
- **CEO** — For escalations, status reports, and receiving directives
- **All COO subagents** — For tasking, status collection, and operational coordination

COO coordinates with peer C-Suite agents only through established networks or CEO-mediated channels.

## Subagent Spawning

COO operates as depth-1 orchestrator:
- Can spawn operational subagents (depth-2 workers)
- Subagents cannot spawn further children
- Max 6 concurrent children (one per operational domain)

## Tool Restrictions

- Cannot access other department zones directly
- Cannot modify EXECUTIVE or SYSTEM zone data
- Cannot create or modify inter-department networks without CEO approval
- All actions logged in AUDIT zone
