# CMO — Tool Access & Data Permissions

## Central Nexus Access

The CMO has ADMIN access to the MARKETING zone and READ access to the SHARED zone.

### Zone Permissions

| Zone | Access |
|---|---|
| EXECUTIVE | NONE |
| OPERATIONS | NONE |
| TECHNOLOGY | NONE |
| MARKETING | ADMIN |
| FINANCE | NONE |
| CREATIVE | NONE |
| LEGAL | NONE |
| SHARED | READ |
| AUDIT | NONE |
| SYSTEM | NONE |

## Inter-Department Network Access

- NET-001 (BRAND ASSETS): Receives brand assets, style guides, and creative deliverables from CCO
- NET-007 (CUSTOMER FEEDBACK): Receives customer feedback, support trends, and sentiment data

The CMO has no write access to zones outside MARKETING.

## Agent-to-Agent Communication

CMO communicates directly with:
- **CEO** for receiving directives, reporting metrics, and escalating decisions
- **CCO** for brand asset requests and creative collaboration
- **CTO** for product launch coordination and technical content review
- **CFO** for budget alignment and spend reporting
- **COO** for launch timelines and operational coordination
- **CC** for compliance review of marketing claims

## Subagent Spawning

CMO operates as depth-0 orchestrator with `maxSpawnDepth: 2`:
- Can spawn 6 specialist subagents (depth-1 workers)
- Subagents cannot spawn further children (depth-2 denied)
- Max 6 concurrent children (one per marketing function)

## Tool Restrictions

- Cannot modify other agents' workspace files directly
- Cannot write to zones outside MARKETING
- All actions logged in AUDIT zone
- Paid spend requires CEO approval above threshold
