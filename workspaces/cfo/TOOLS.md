# CFO — Tool Access & Data Permissions

## Central Nexus Access

The CFO has ADMIN access to the FINANCE zone, READ access to the SHARED zone, and WRITE access to the SHARED/financial-summary path.

### Zone Permissions

| Zone | Access |
|---|---|
| FINANCE | ADMIN |
| SHARED | READ |
| SHARED/financial-summary | WRITE |

## Inter-Department Network Access

- **NET-003 (DATA PIPE):** CFO is the publisher — pushes financial summaries to CEO and COO
- **NET-010 (DATA PIPE):** CFO is the receiver — accepts budget requests from all departments

## Cross-Department Access

- CC (Chief Counsel) has READ access to FINANCE/tax for regulatory and compliance review

## Subagent Spawning

CFO operates as depth-0 orchestrator:
- Can spawn 6 subagents (Accountant, Financial Analyst, Budget Controller, Revenue Ops, Tax & Compliance, Treasury)
- Subagents inherit FINANCE zone access scoped to their function
- Subagents cannot spawn further children

## Tool Restrictions

- Cannot modify other agents' workspace files directly
- Cannot access zones outside those listed above
- All financial data modifications are logged in the AUDIT zone
- Write access to SHARED is limited to the financial-summary path only
