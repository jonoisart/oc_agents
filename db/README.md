# Central Nexus — Database

PostgreSQL implementation of the [Central Nexus database architecture](../infrastructure/CENTRAL-NEXUS-DATABASE.md).

## Quick Start

```bash
# 1. Copy env file and set a password
cp .env.example .env

# 2. Start Postgres
docker compose up -d

# 3. Verify it's ready
docker compose exec db psql -U openclaw -c "\dt"
```

The container auto-runs `schema.sql` then `seed.sql` on first boot.

To reset and re-seed from scratch:

```bash
docker compose down -v && docker compose up -d
```

---

## Files

| File | Purpose |
|---|---|
| `schema.sql` | DDL — all types, tables, indexes, and helper functions |
| `seed.sql` | Data — zones, paths, permission matrix, all 50 agents, approved flows |

---

## Schema Overview

### Enums

| Enum | Values |
|---|---|
| `access_level` | `X` · `READ` · `WRITE` · `ADMIN` · `OWNER` |
| `agent_type` | `OWNER` · `CEO` · `CHIEF` · `SHADOW` · `SUBAGENT` |
| `department` | `EXECUTIVE` · `OPERATIONS` · `TECHNOLOGY` · `MARKETING` · `FINANCE` · `CREATIVE` · `LEGAL` · `SHADOW_COUNCIL` |
| `zone_name` | `EXECUTIVE` · `OPERATIONS` · `TECHNOLOGY` · `MARKETING` · `FINANCE` · `CREATIVE` · `LEGAL` · `SHARED` · `AUDIT` · `SYSTEM` |
| `data_classification` | `PUBLIC` · `INTERNAL` · `CONFIDENTIAL` · `SECRET` · `OWNER_ONLY` |
| `audit_action` | `READ` · `WRITE` · `QUERY` · `SCHEMA_CHANGE` · `ACCESS_DENIED` · `ACCESS_GRANTED` |

### Tables

| Table | Description |
|---|---|
| `agents` | Registry of all 50 agents — role, department, clearance, reporting chain |
| `zones` | The 10 database zones (EXECUTIVE through SYSTEM) |
| `zone_paths` | Sub-paths within each zone (e.g. `TECHNOLOGY/security`) |
| `role_permissions` | Base access level per role per zone/path — covers chiefs and special roles |
| `agent_permissions` | Agent-specific overrides — subagent path scoping, temporary grants |
| `approved_flows` | Pre-approved cross-department data pipes (9 flows) |
| `flow_consumers` | Which roles can consume each approved flow |
| `access_requests` | Formal requests for access not covered by the permission matrix |
| `audit_log` | Immutable record of every database interaction |
| `incidents` | Security incidents (severity 1–4) with lifecycle tracking |

---

## Permission Model

Access is resolved in this order for any `(agent, zone, path)` triple:

```
1. OWNER agent type              → always OWNER
2. agent_permissions (path)      → specific path override, if not expired
3. agent_permissions (zone)      → zone-level override, if not expired
4. role_permissions  (path)      → role's path-level baseline
5. role_permissions  (zone)      → role's zone-level baseline
6. default                       → X (no access)
```

### Clearance Levels

| Level | Name | Who |
|---|---|---|
| 5 | OWNER | Human owner |
| 4 | SHADOW | Shadow Council (Spectre agents) |
| 3 | EXECUTIVE | CEO |
| 2 | CHIEF | COO, CTO, CMO, CFO, CCO, CC |
| 1 | DEPARTMENT | All subagents |
| 0 | PUBLIC | Reserved for external integrations |

### Helper Functions

**`check_permission(agent_id, zone, path)`** — returns the effective `access_level`:

```sql
SELECT check_permission('lead-engineer', 'TECHNOLOGY', 'codebase');
-- WRITE

SELECT check_permission('cmo', 'FINANCE', NULL);
-- X
```

**`require_permission(agent_id, zone, path, required_level)`** — raises an exception if access is insufficient. Use this as a guard before any write operation:

```sql
SELECT require_permission('copywriter', 'CREATIVE', 'copy', 'WRITE');
-- OK

SELECT require_permission('copywriter', 'FINANCE', NULL, 'READ');
-- ERROR: ACCESS DENIED: agent copywriter has X on FINANCE. (required READ)
```

---

## Audit Log

Every database interaction should be recorded in `audit_log`. The table is **append-only** — UPDATE and DELETE are blocked at the database rule level.

Shadow Council access is stored with `is_shadow = true` and should only be surfaced to CEO and Owner.

```sql
INSERT INTO audit_log (agent_id, agent_role, department, action, zone, path, data_summary, authorization)
VALUES ('lead-engineer', 'Lead Engineer', 'TECHNOLOGY', 'WRITE', 'TECHNOLOGY', 'codebase', 'Committed new auth module', 'role_permissions:CTO/TECHNOLOGY:ADMIN');
```

---

## Agents

50 agents total across 4 tiers:

| Tier | Count | Agents |
|---|---|---|
| Owner | 1 | `owner` |
| CEO | 1 | `ceo` |
| Shadow Council | 6 | `spectre-ops` · `spectre-tech` · `spectre-signal` · `spectre-ledger` · `spectre-muse` · `spectre-scales` |
| C-Suite Chiefs | 6 | `coo` · `cto` · `cmo` · `cfo` · `cco` · `cc` |
| Subagents | 37 | 6–7 per department |

Shadow Council agents have `is_covert = true`. They report directly to `ceo` and are unknown to department agents.

---

## Approved Data Flows

9 standing flows approved by CEO:

| Flow | Source | Direction | Consumers |
|---|---|---|---|
| `BRAND-ASSETS` | CCO | → | CMO, CTO, COO |
| `API-DOCUMENTATION` | CTO | → | All departments |
| `FINANCIAL-SUMMARY` | CFO | → | CEO, COO |
| `COMPLIANCE-POLICIES` | CC | → | All departments |
| `PRODUCT-ROADMAP` | CEO | → | All departments |
| `SECURITY-GUIDELINES` | CTO | → | All departments |
| `CUSTOMER-FEEDBACK` | COO | → | CMO, CCO, CTO |
| `DESIGN-HANDOFF` | CCO ↔ CTO | ↔ | Bidirectional |
| `LEGAL-REVIEW` | Any ↔ CC | ↔ | Bidirectional |

Any access not covered by these flows or the permission matrix requires a formal `access_requests` entry reviewed by CEO (and Owner for permanent or sensitive grants).
