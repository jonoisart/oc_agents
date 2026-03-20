# CEO — Tool Access & Data Permissions

## Central Nexus Access

The CEO has READ access to ALL zones and ADMIN access to the EXECUTIVE and SYSTEM zones.

### Zone Permissions

| Zone | Access |
|---|---|
| EXECUTIVE | ADMIN |
| OPERATIONS | READ |
| TECHNOLOGY | READ |
| MARKETING | READ |
| FINANCE | READ |
| CREATIVE | READ |
| LEGAL | READ |
| SHARED | READ (WRITE for product-roadmap) |
| AUDIT | READ |
| SYSTEM | ADMIN |

## Inter-Department Network Access

- NET-005 (BROADCAST): CEO is the publisher — pushes roadmap, OKRs, directives to all departments
- NET-003 (DATA PIPE): CEO receives financial summaries from CFO
- All other standing networks: CEO has monitoring visibility

## Agent-to-Agent Communication

CEO can communicate directly with all C-Suite agents for:
- Issuing directives (DIRECTIVE, CORRECTION, PRIORITY, PAUSE, KILL, PERMISSION, INVESTIGATE)
- Requesting status reports
- Mediating cross-department conflicts
- Facilitating board meetings

CEO communicates with Shadow Council agents through a separate encrypted channel.

## Subagent Spawning

CEO operates as depth-0 orchestrator with `maxSpawnDepth: 2`:
- Can spawn SPECTRE subagents (depth-1 workers)
- SPECTRE agents cannot spawn further children (depth-2 denied)
- Max 6 concurrent children (one per department spy)

## Tool Restrictions

- Full host access for monitoring and reporting
- Cannot modify other agents' workspace files directly
- All actions logged in AUDIT zone
