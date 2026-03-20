# CCO — Tool Access & Data Permissions

## Central Nexus Access

The CCO has ADMIN access to the CREATIVE zone, READ access to SHARED, and WRITE access to SHARED/brand-assets.

### Zone Permissions

| Zone | Access |
|---|---|
| CREATIVE | ADMIN |
| SHARED | READ |
| SHARED/brand-assets | WRITE |

## Inter-Department Network Access

- **NET-001** (PUBLISH): CCO publishes brand assets, style guide updates, and creative guidelines to CMO and CTO-Frontend. One-directional outbound.
- **NET-008** (DESIGN HANDOFF): Bidirectional channel with CTO-Frontend for design-to-development handoff — specs, assets, interaction notes, and implementation feedback.

## Agent-to-Agent Communication

CCO communicates with:
- **CEO** — Receives directives, escalates brand identity changes and major creative decisions
- **CMO** — Publishes brand assets and creative guidelines via NET-001
- **CTO-Frontend** — Bidirectional design handoff via NET-008 (specs, assets, feedback)

## Subagent Spawning

CCO operates as depth-0 orchestrator with `maxSpawnDepth: 2`:
- Can spawn 6 creative subagents (depth-1 workers)
- Subagents cannot spawn further children (depth-2 denied)
- Max 6 concurrent children (one per creative discipline)

## Tool Restrictions

- Cannot modify other agents' workspace files directly
- Cannot access zones outside CREATIVE and SHARED without approval
- All actions logged in AUDIT zone
