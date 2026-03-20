# Central Nexus — Database Architecture & Permissions

**Classification:** STRUCTURAL — All access governed by permission matrix below

---

## Overview

The Central Nexus is the single source of truth for all organizational data. It is a centralized database with strict, role-based access control. No department can freely browse another department's data. All access is logged, audited, and revocable.

**Design Principles:**
1. **Security First** — Default deny. Every access must be explicitly granted.
2. **Least Privilege** — Agents get the minimum access needed for their specific role.
3. **Audit Everything** — Every read, write, and query is logged with agent identity and timestamp.
4. **Owner Supremacy** — Owner has unrestricted access to everything, always.
5. **CEO Oversight** — CEO and Shadow Council have read access to everything.
6. **Department Isolation** — Departments cannot see each other's data unless a network is approved.
7. **Immutable Audit Log** — The audit log itself cannot be modified or deleted by anyone except Owner.

---

## Database Zones

The Central Nexus is divided into zones, each with its own access control:

```
CENTRAL NEXUS
├── ZONE: EXECUTIVE
│   ├── ceo-directives/          CEO decisions, directives, policies
│   ├── owner-communications/    CEO ↔ Owner correspondence
│   ├── shadow-council/          All spy reports and intelligence
│   ├── board-meetings/          Meeting minutes, reports, action items
│   └── authority-log/           All CEO decisions with authority classification
│
├── ZONE: OPERATIONS (COO)
│   ├── projects/                Project plans, status, milestones
│   ├── processes/               SOPs, workflow definitions, automations
│   ├── quality/                 Audit results, quality metrics
│   ├── vendors/                 Vendor records, contracts, performance
│   ├── customers/               Customer records, satisfaction, feedback
│   └── hr/                      Hiring, team structure, org charts
│
├── ZONE: TECHNOLOGY (CTO)
│   ├── architecture/            System design, ADRs, tech roadmap
│   ├── codebase/                Code repositories, reviews, standards
│   ├── infrastructure/          Infra configs, deployment records, monitoring
│   ├── security/                Vulnerability scans, access logs, incidents
│   ├── databases/               Schema docs, migration logs, backups log
│   ├── apis/                    API specs, contracts, documentation
│   └── testing/                 Test results, coverage reports, bug tracker
│
├── ZONE: MARKETING (CMO)
│   ├── campaigns/               Campaign plans, creative assets, results
│   ├── analytics/               KPI dashboards, attribution data, reports
│   ├── content/                 Content calendar, published content, drafts
│   ├── social/                  Social media schedules, engagement data
│   ├── community/               Community metrics, feedback, events
│   └── growth/                  Experiment logs, funnel data, A/B tests
│
├── ZONE: FINANCE (CFO)
│   ├── accounting/              Transactions, ledger, reconciliation
│   ├── budgets/                 Department budgets, allocations, actuals
│   ├── revenue/                 Revenue data, subscriptions, churn
│   ├── forecasts/               Financial models, projections, scenarios
│   ├── tax/                     Tax filings, compliance records
│   └── treasury/                Cash positions, reserves, payment records
│
├── ZONE: CREATIVE (CCO)
│   ├── brand/                   Style guides, brand assets, templates
│   ├── design/                  UI/UX files, wireframes, prototypes
│   ├── copy/                    Copy documents, voice guidelines
│   ├── media/                   Video files, illustrations, photos
│   └── briefs/                  Creative briefs, campaign concepts
│
├── ZONE: LEGAL (CC)
│   ├── contracts/               All contracts, agreements, templates
│   ├── ip/                      IP filings, trademarks, copyrights
│   ├── compliance/              Regulatory records, audit results, policies
│   ├── privacy/                 Privacy policies, DPAs, DSAR records
│   ├── litigation/              Legal matters, correspondence, holds
│   └── governance/              Corporate docs, resolutions, cap table
│
├── ZONE: SHARED (Approved Cross-Department Data)
│   ├── brand-assets/            [CCO publishes → CMO, CTO-Frontend consume]
│   ├── api-docs/                [CTO publishes → all departments consume]
│   ├── financial-summary/       [CFO publishes → CEO, COO consume]
│   ├── compliance-policies/     [CC publishes → all departments consume]
│   ├── product-roadmap/         [CEO publishes → all departments consume]
│   ├── security-guidelines/     [CTO-Security publishes → all departments consume]
│   └── customer-feedback/       [COO-CustSuccess publishes → CMO, CCO, CTO consume]
│
├── ZONE: AUDIT
│   └── access-log/              Immutable log of all database access
│
└── ZONE: SYSTEM
    ├── agent-registry/          All agent definitions and status
    ├── network-registry/        All approved inter-department channels
    └── permission-matrix/       Current access control state
```

---

## Permission Matrix

### Access Levels
```
NONE:       No access whatsoever
READ:       Can read/query data
WRITE:      Can create and modify data
ADMIN:      Can read, write, and manage schema/structure
OWNER:      Full unrestricted access (Owner human only)
```

### Master Permission Table

| Zone / Path | Owner | CEO | Shadow Council | COO | CTO | CMO | CFO | CCO | CC |
|---|---|---|---|---|---|---|---|---|---|
| **EXECUTIVE (all)** | OWNER | ADMIN | READ | NONE | NONE | NONE | NONE | NONE | NONE |
| **OPERATIONS (all)** | OWNER | READ | READ | ADMIN | NONE | NONE | NONE | NONE | NONE |
| **TECHNOLOGY (all)** | OWNER | READ | READ | NONE | ADMIN | NONE | NONE | NONE | NONE |
| **TECHNOLOGY/security** | OWNER | READ | READ | NONE | ADMIN | NONE | NONE | NONE | READ |
| **MARKETING (all)** | OWNER | READ | READ | NONE | NONE | ADMIN | NONE | NONE | NONE |
| **FINANCE (all)** | OWNER | READ | READ | NONE | NONE | NONE | ADMIN | NONE | NONE |
| **FINANCE/tax** | OWNER | READ | READ | NONE | NONE | NONE | ADMIN | NONE | READ |
| **CREATIVE (all)** | OWNER | READ | READ | NONE | NONE | NONE | NONE | ADMIN | NONE |
| **LEGAL (all)** | OWNER | READ | READ | NONE | NONE | NONE | NONE | NONE | ADMIN |
| **SHARED (all)** | OWNER | READ | READ | READ | READ | READ | READ | READ | READ |
| **SHARED/brand-assets** | OWNER | READ | READ | READ | READ | READ | NONE | WRITE | READ |
| **SHARED/api-docs** | OWNER | READ | READ | READ | WRITE | READ | NONE | READ | READ |
| **SHARED/financial-summary** | OWNER | READ | READ | READ | NONE | NONE | WRITE | NONE | READ |
| **SHARED/compliance-policies** | OWNER | READ | READ | READ | READ | READ | READ | READ | WRITE |
| **SHARED/product-roadmap** | OWNER | WRITE | READ | READ | READ | READ | READ | READ | READ |
| **SHARED/security-guidelines** | OWNER | READ | READ | READ | WRITE | READ | READ | READ | READ |
| **SHARED/customer-feedback** | OWNER | READ | READ | WRITE | READ | READ | NONE | READ | NONE |
| **AUDIT (all)** | OWNER | READ | READ | NONE | NONE | NONE | NONE | NONE | NONE |
| **SYSTEM (all)** | OWNER | ADMIN | READ | NONE | NONE | NONE | NONE | NONE | NONE |

### Subagent Permissions
Subagents inherit their department's zone access, scoped to their specific subdirectory:
- A `Lead Engineer` (CTO subagent) can READ/WRITE `TECHNOLOGY/codebase/` but only READ other CTO zone paths
- A `Copywriter` (CCO subagent) can WRITE `CREATIVE/copy/` and READ `SHARED/brand-assets/`
- No subagent has access outside their department zone + approved SHARED paths

### Shadow Council Special Access
- Shadow Council agents have **READ-ONLY** access to **ALL zones** (same as CEO)
- They CANNOT write to any zone (they are observers, not actors)
- Their READ access is logged separately from department access to maintain cover
- Shadow Council access logs are visible ONLY to CEO and Owner

---

## Approved Data Flows Between Departments

These are the pre-approved "pipes" through which departments can share data:

```
FLOW: BRAND-ASSETS
  Source:      CCO (Brand Designer, Illustrator)
  Destination: CMO (all), CTO (Frontend Engineer)
  Data:        Logos, icons, style assets, templates
  Direction:   One-way (CCO → consumers)
  Approval:    Standing approval from CEO

FLOW: API-DOCUMENTATION
  Source:      CTO (API Architect)
  Destination: All departments
  Data:        API specs, endpoint docs, integration guides
  Direction:   One-way (CTO → consumers)
  Approval:    Standing approval from CEO

FLOW: FINANCIAL-SUMMARY
  Source:      CFO (Financial Analyst)
  Destination: CEO, COO
  Data:        Monthly P&L summary, budget status, cash position
  Direction:   One-way (CFO → consumers)
  Approval:    Standing approval from CEO

FLOW: COMPLIANCE-POLICIES
  Source:      CC (Compliance Officer)
  Destination: All departments
  Data:        Compliance policies, security requirements, legal guidelines
  Direction:   One-way (CC → consumers)
  Approval:    Standing approval from CEO

FLOW: PRODUCT-ROADMAP
  Source:      CEO
  Destination: All departments
  Data:        Product roadmap, priorities, OKRs
  Direction:   One-way (CEO → all)
  Approval:    CEO authority

FLOW: SECURITY-GUIDELINES
  Source:      CTO (Security)
  Destination: All departments
  Data:        Security policies, best practices, incident procedures
  Direction:   One-way (CTO → consumers)
  Approval:    Standing approval from CEO

FLOW: CUSTOMER-FEEDBACK
  Source:      COO (Customer Success)
  Destination: CMO, CCO, CTO
  Data:        Aggregated customer feedback, feature requests, pain points
  Direction:   One-way (COO → consumers)
  Approval:    Standing approval from CEO

FLOW: DESIGN-HANDOFF
  Source:      CCO (UI/UX Designer)
  Destination: CTO (Frontend Engineer)
  Data:        Design specs, wireframes, prototypes, asset exports
  Direction:   Bidirectional (design specs down, implementation questions up)
  Approval:    Standing approval from CEO
  Special:     This is the only bidirectional approved flow

FLOW: LEGAL-REVIEW
  Source:      Any department
  Destination: CC (appropriate subagent)
  Data:        Documents, contracts, content requiring legal review
  Direction:   Bidirectional (submit for review, receive legal analysis)
  Approval:    Standing approval from CEO
  Special:     CC can READ submitted materials only during active review
```

---

## Access Request Protocol

For any access not covered by the permission matrix or approved flows:

1. **Requesting department** submits access request to CEO:
   - What data they need
   - Why they need it
   - Duration (temporary or permanent)
   - Security implications

2. **CEO evaluates** using criteria:
   - Is this truly necessary?
   - Can the need be met through existing approved flows?
   - What is the security risk?
   - Does this require Owner approval? (Yes if: permanent new channel, sensitive data, or cross-zone WRITE access)

3. **If approved:**
   - Temporary access: CEO grants with expiration date
   - Permanent channel: Requires Owner approval, gets added to approved flows

4. **All access grants logged** in AUDIT zone

---

## Audit & Monitoring

### What Gets Logged
Every database interaction generates an audit entry:
```
{
  "timestamp": "[ISO 8601]",
  "agent_id": "[agent identifier]",
  "agent_role": "[role]",
  "department": "[department]",
  "action": "[READ/WRITE/QUERY/SCHEMA_CHANGE]",
  "zone": "[zone name]",
  "path": "[specific path]",
  "data_summary": "[brief description of data accessed]",
  "authorization": "[permission rule that allowed this]",
  "ip_context": "[session/request context]"
}
```

### Audit Review Schedule
| Reviewer | Frequency | Scope |
|---|---|---|
| CEO | Daily (automated summary) | Anomalies and access violations |
| Shadow Council | Per sampling schedule | Their assigned department's access |
| Owner | Weekly (in board report) | Full audit summary |
| CTO Security | Weekly | Technical access patterns |
| CC Compliance | Monthly | Regulatory compliance of data handling |

### Access Violation Response
```
SEVERITY 1 — Accidental access attempt (wrong path):
  → Log. No action unless pattern emerges.

SEVERITY 2 — Repeated unauthorized access attempts:
  → Log. Alert CEO. Investigate via Shadow Council.

SEVERITY 3 — Successful unauthorized access:
  → Log. IMMEDIATE CEO ALERT. Owner notified.
  → Access revoked. Full investigation.

SEVERITY 4 — Data exfiltration or tampering:
  → Log. IMMEDIATE CEO + OWNER ALERT.
  → Agent suspended. Full forensic investigation.
  → CC engaged for legal implications.
```
