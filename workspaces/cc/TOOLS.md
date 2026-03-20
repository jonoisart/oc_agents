# CC -- Tool Access & Data Permissions

## Central Nexus Access

### Zone Permissions

| Zone | Access |
|---|---|
| LEGAL | ADMIN |
| SHARED | READ |
| SHARED/compliance-policies | WRITE |
| TECHNOLOGY/security | READ |
| FINANCE/tax | READ |

### Cross-Department Visibility

- **TECHNOLOGY/security** -- READ access for security incident legal coordination, breach notification obligations, and compliance overlap
- **FINANCE/tax** -- READ access for tax compliance review, financial regulation monitoring, and audit cooperation

## Inter-Department Network Access

### Standing Networks

| Network | Direction | Purpose |
|---|---|---|
| NET-004 | PUBLISH | Publishes compliance policies to all departments |
| NET-009 | BIDIRECTIONAL | Receives legal review submissions from any department; returns legal analysis and recommendations |

### Incident Networks

| Network | Participants | Purpose |
|---|---|---|
| NET-INC-001 | CC + CTO-Security | Security incident coordination -- activated when a security breach or legal-security overlap is detected |
| NET-INC-003 | CC + CFO | Legal and financial incident coordination -- activated when a matter involves both legal exposure and financial impact |

## Subagent Spawning

CC operates as depth-1 orchestrator with `maxSpawnDepth: 2`:
- Can spawn 6 subagents (depth-2 workers)
- Subagents cannot spawn further children
- Max 6 concurrent children (one per legal function)

## Tool Restrictions

- ADMIN access limited to LEGAL zone only
- Cannot modify other departments' workspace files
- Cannot access EXECUTIVE, AUDIT, or SYSTEM zones
- All actions logged in AUDIT zone
- Security incident escalations bypass normal channels via NET-INC-001
- Financial incident escalations bypass normal channels via NET-INC-003
