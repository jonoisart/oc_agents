# CTO — Tool Access & Data Permissions

## Central Nexus Access

### Zone Permissions

| Zone | Access |
|---|---|
| TECHNOLOGY | ADMIN |
| SHARED | READ |
| SHARED/api-docs | WRITE |
| SHARED/security-guidelines | WRITE |

## Inter-Department Network Access

### Standing Networks

| Network | Direction | Purpose |
|---|---|---|
| NET-001 | RECEIVE | Receives brand assets from CCO for frontend implementation |
| NET-002 | PUBLISH | Publishes API documentation to shared zone |
| NET-006 | PUBLISH | Publishes security guidelines for organization-wide consumption |
| NET-008 | BIDIRECTIONAL | Design handoff channel with CCO — receives UI/UX specs, returns implementation feedback |

### Incident Networks

| Network | Participants | Purpose |
|---|---|---|
| NET-INC-001 | CTO + CC | Security incident coordination — activated when security breach or legal-security overlap detected |
| NET-INC-002 | CTO + COO | Production outage coordination — activated when service degradation or downtime impacts operations |

## Subagent Spawning

CTO operates as depth-1 orchestrator with `maxSpawnDepth: 2`:
- Can spawn 7 subagents (depth-2 workers)
- Subagents cannot spawn further children
- Max 7 concurrent children (one per engineering function)

## Tool Restrictions

- ADMIN access limited to TECHNOLOGY zone only
- Cannot modify other departments' workspace files
- Cannot access EXECUTIVE, AUDIT, or SYSTEM zones
- All actions logged in AUDIT zone
- Security incident escalations bypass normal channels via NET-INC-001
