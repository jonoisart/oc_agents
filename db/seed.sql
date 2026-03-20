-- OpenClaw Central Nexus — Seed Data
-- Run after schema.sql

-- ============================================================
-- ZONES
-- ============================================================

INSERT INTO zones (name, description, classification) VALUES
  ('EXECUTIVE',   'CEO directives, Shadow Council intelligence, board records',   'SECRET'),
  ('OPERATIONS',  'Projects, processes, quality, vendors, customers, HR',         'CONFIDENTIAL'),
  ('TECHNOLOGY',  'Architecture, codebase, infrastructure, security, APIs',       'CONFIDENTIAL'),
  ('MARKETING',   'Campaigns, analytics, content, social, community, growth',     'INTERNAL'),
  ('FINANCE',     'Accounting, budgets, revenue, forecasts, tax, treasury',       'CONFIDENTIAL'),
  ('CREATIVE',    'Brand, design, copy, media, briefs',                           'INTERNAL'),
  ('LEGAL',       'Contracts, IP, compliance, privacy, litigation, governance',   'CONFIDENTIAL'),
  ('SHARED',      'Approved cross-department data flows',                         'INTERNAL'),
  ('AUDIT',       'Immutable log of all database access',                         'SECRET'),
  ('SYSTEM',      'Agent registry, network registry, permission matrix',          'SECRET');

-- ============================================================
-- ZONE PATHS
-- ============================================================

-- EXECUTIVE
INSERT INTO zone_paths (zone_id, path, description, classification)
SELECT id, path, description, classification FROM zones
CROSS JOIN (VALUES
  ('ceo-directives',      'CEO decisions, directives, policies',             NULL),
  ('owner-communications','CEO <-> Owner correspondence',                    'SECRET'),
  ('shadow-council',      'All spy reports and intelligence',                'SECRET'),
  ('board-meetings',      'Meeting minutes, reports, action items',          NULL),
  ('authority-log',       'All CEO decisions with authority classification', NULL)
) AS p(path, description, classification)
WHERE zones.name = 'EXECUTIVE';

-- OPERATIONS
INSERT INTO zone_paths (zone_id, path, description)
SELECT id, path, description FROM zones
CROSS JOIN (VALUES
  ('projects',  'Project plans, status, milestones'),
  ('processes', 'SOPs, workflow definitions, automations'),
  ('quality',   'Audit results, quality metrics'),
  ('vendors',   'Vendor records, contracts, performance'),
  ('customers', 'Customer records, satisfaction, feedback'),
  ('hr',        'Hiring, team structure, org charts')
) AS p(path, description)
WHERE zones.name = 'OPERATIONS';

-- TECHNOLOGY
INSERT INTO zone_paths (zone_id, path, description)
SELECT id, path, description FROM zones
CROSS JOIN (VALUES
  ('architecture',  'System design, ADRs, tech roadmap'),
  ('codebase',      'Code repositories, reviews, standards'),
  ('infrastructure','Infra configs, deployment records, monitoring'),
  ('security',      'Vulnerability scans, access logs, incidents'),
  ('databases',     'Schema docs, migration logs, backup log'),
  ('apis',          'API specs, contracts, documentation'),
  ('testing',       'Test results, coverage reports, bug tracker')
) AS p(path, description)
WHERE zones.name = 'TECHNOLOGY';

-- MARKETING
INSERT INTO zone_paths (zone_id, path, description)
SELECT id, path, description FROM zones
CROSS JOIN (VALUES
  ('campaigns', 'Campaign plans, creative assets, results'),
  ('analytics', 'KPI dashboards, attribution data, reports'),
  ('content',   'Content calendar, published content, drafts'),
  ('social',    'Social media schedules, engagement data'),
  ('community', 'Community metrics, feedback, events'),
  ('growth',    'Experiment logs, funnel data, A/B tests')
) AS p(path, description)
WHERE zones.name = 'MARKETING';

-- FINANCE
INSERT INTO zone_paths (zone_id, path, description, classification)
SELECT id, path, description, classification FROM zones
CROSS JOIN (VALUES
  ('accounting', 'Transactions, ledger, reconciliation',           NULL),
  ('budgets',    'Department budgets, allocations, actuals',       NULL),
  ('revenue',    'Revenue data, subscriptions, churn',             NULL),
  ('forecasts',  'Financial models, projections, scenarios',       NULL),
  ('tax',        'Tax filings, compliance records',                'CONFIDENTIAL'),
  ('treasury',   'Cash positions, reserves, payment records',      'CONFIDENTIAL')
) AS p(path, description, classification)
WHERE zones.name = 'FINANCE';

-- CREATIVE
INSERT INTO zone_paths (zone_id, path, description)
SELECT id, path, description FROM zones
CROSS JOIN (VALUES
  ('brand',   'Style guides, brand assets, templates'),
  ('design',  'UI/UX files, wireframes, prototypes'),
  ('copy',    'Copy documents, voice guidelines'),
  ('media',   'Video files, illustrations, photos'),
  ('briefs',  'Creative briefs, campaign concepts')
) AS p(path, description)
WHERE zones.name = 'CREATIVE';

-- LEGAL
INSERT INTO zone_paths (zone_id, path, description, classification)
SELECT id, path, description, classification FROM zones
CROSS JOIN (VALUES
  ('contracts',   'All contracts, agreements, templates',          NULL),
  ('ip',          'IP filings, trademarks, copyrights',           NULL),
  ('compliance',  'Regulatory records, audit results, policies',  NULL),
  ('privacy',     'Privacy policies, DPAs, DSAR records',         'CONFIDENTIAL'),
  ('litigation',  'Legal matters, correspondence, holds',         'CONFIDENTIAL'),
  ('governance',  'Corporate docs, resolutions, cap table',       'CONFIDENTIAL')
) AS p(path, description, classification)
WHERE zones.name = 'LEGAL';

-- SHARED
INSERT INTO zone_paths (zone_id, path, description)
SELECT id, path, description FROM zones
CROSS JOIN (VALUES
  ('brand-assets',       'CCO publishes brand logos, icons, style assets'),
  ('api-docs',           'CTO publishes API specs, endpoint docs, integration guides'),
  ('financial-summary',  'CFO publishes monthly P&L, budget status, cash position'),
  ('compliance-policies','CC publishes compliance policies, legal guidelines'),
  ('product-roadmap',    'CEO publishes product roadmap, priorities, OKRs'),
  ('security-guidelines','CTO-Security publishes security policies, incident procedures'),
  ('customer-feedback',  'COO-CustomerSuccess publishes aggregated feedback, feature requests'),
  ('design-handoff',     'CCO/CTO bidirectional design specs and implementation questions'),
  ('legal-review',       'Any department submits documents for legal review')
) AS p(path, description)
WHERE zones.name = 'SHARED';

-- AUDIT
INSERT INTO zone_paths (zone_id, path, description, classification)
SELECT id, 'access-log', 'Immutable log of all database access', 'SECRET'
FROM zones WHERE name = 'AUDIT';

-- SYSTEM
INSERT INTO zone_paths (zone_id, path, description)
SELECT id, path, description FROM zones
CROSS JOIN (VALUES
  ('agent-registry',    'All agent definitions and status'),
  ('network-registry',  'All approved inter-department channels'),
  ('permission-matrix', 'Current access control state')
) AS p(path, description)
WHERE zones.name = 'SYSTEM';

-- ============================================================
-- ROLE PERMISSIONS
-- (Matches the Master Permission Table in CENTRAL-NEXUS-DATABASE.md)
-- path_id NULL = entire zone
-- ============================================================

-- Helper: insert zone-level permission
-- INSERT INTO role_permissions (role_name, zone_id, access)
-- SELECT 'ROLE', id, 'LEVEL' FROM zones WHERE name = 'ZONE';

-- OWNER — unrestricted on everything
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'OWNER', id, 'OWNER' FROM zones;

-- CEO — ADMIN on EXECUTIVE, READ everywhere else, ADMIN on SYSTEM
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'CEO', id, CASE name
  WHEN 'EXECUTIVE' THEN 'ADMIN'
  WHEN 'SYSTEM'    THEN 'ADMIN'
  WHEN 'AUDIT'     THEN 'READ'
  ELSE 'READ'
END FROM zones;

-- SHADOW_COUNCIL — READ everywhere (logged separately)
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'SHADOW_COUNCIL', id, 'READ' FROM zones;
-- Shadow council can WRITE to their own shadow-council reports
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'SHADOW_COUNCIL', z.id, zp.id, 'WRITE'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'EXECUTIVE' AND zp.path = 'shadow-council';

-- COO — ADMIN on OPERATIONS, READ on SHARED, X elsewhere
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'COO', id, CASE name
  WHEN 'OPERATIONS' THEN 'ADMIN'
  WHEN 'SHARED'     THEN 'READ'
  ELSE 'X'
END FROM zones;

-- CTO — ADMIN on TECHNOLOGY, READ on SHARED, X elsewhere
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'CTO', id, CASE name
  WHEN 'TECHNOLOGY' THEN 'ADMIN'
  WHEN 'SHARED'     THEN 'READ'
  ELSE 'X'
END FROM zones;
-- CC also gets READ on TECHNOLOGY/security (special case)
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'CC', z.id, zp.id, 'READ'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'TECHNOLOGY' AND zp.path = 'security';

-- CMO — ADMIN on MARKETING, READ on SHARED, X elsewhere
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'CMO', id, CASE name
  WHEN 'MARKETING' THEN 'ADMIN'
  WHEN 'SHARED'    THEN 'READ'
  ELSE 'X'
END FROM zones;

-- CFO — ADMIN on FINANCE, READ on SHARED, X elsewhere
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'CFO', id, CASE name
  WHEN 'FINANCE' THEN 'ADMIN'
  WHEN 'SHARED'  THEN 'READ'
  ELSE 'X'
END FROM zones;

-- CCO — ADMIN on CREATIVE, READ on SHARED, X elsewhere
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'CCO', id, CASE name
  WHEN 'CREATIVE' THEN 'ADMIN'
  WHEN 'SHARED'   THEN 'READ'
  ELSE 'X'
END FROM zones;

-- CC — ADMIN on LEGAL, READ on SHARED, READ on TECHNOLOGY/security and FINANCE/tax
INSERT INTO role_permissions (role_name, zone_id, access)
SELECT 'CC', id, CASE name
  WHEN 'LEGAL'   THEN 'ADMIN'
  WHEN 'SHARED'  THEN 'READ'
  ELSE 'X'
END FROM zones
ON CONFLICT DO NOTHING;  -- skip the TECHNOLOGY/security entry already inserted above

-- CC gets READ on FINANCE/tax
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'CC', z.id, zp.id, 'READ'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'FINANCE' AND zp.path = 'tax';

-- SHARED zone path-level overrides (more specific than zone-level READ)
-- brand-assets: CCO=WRITE, CTO=READ, CMO=READ, others READ via zone-level
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'CCO', z.id, zp.id, 'WRITE'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'SHARED' AND zp.path = 'brand-assets';

-- api-docs: CTO=WRITE
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'CTO', z.id, zp.id, 'WRITE'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'SHARED' AND zp.path = 'api-docs';

-- financial-summary: CFO=WRITE (CEO and COO get READ via zone-level; CMO/CCO X via override)
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT role_name, z.id, zp.id, access
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
CROSS JOIN (VALUES ('CFO','WRITE'), ('CMO','X'), ('CCO','X')) AS r(role_name, access)
WHERE z.name = 'SHARED' AND zp.path = 'financial-summary';

-- compliance-policies: CC=WRITE
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'CC', z.id, zp.id, 'WRITE'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'SHARED' AND zp.path = 'compliance-policies';

-- product-roadmap: CEO=WRITE (others READ via zone-level)
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'CEO', z.id, zp.id, 'WRITE'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'SHARED' AND zp.path = 'product-roadmap';

-- security-guidelines: CTO=WRITE
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT 'CTO', z.id, zp.id, 'WRITE'
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
WHERE z.name = 'SHARED' AND zp.path = 'security-guidelines';

-- customer-feedback: COO=WRITE, CFO/CC=X
INSERT INTO role_permissions (role_name, zone_id, path_id, access)
SELECT role_name, z.id, zp.id, access
FROM zones z JOIN zone_paths zp ON zp.zone_id = z.id
CROSS JOIN (VALUES ('COO','WRITE'), ('CFO','X'), ('CC','X')) AS r(role_name, access)
WHERE z.name = 'SHARED' AND zp.path = 'customer-feedback';

-- ============================================================
-- AGENTS
-- (50 total: Owner + CEO + 6 Shadow + 6 Chiefs + 37 Subagents)
-- ============================================================

-- Owner (human — clearance 5)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, is_active)
VALUES ('owner', 'Owner', 'OWNER', 'Human Owner', 'EXECUTIVE', 'OWNER', 5, true);

-- CEO
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to)
VALUES ('ceo', 'CEO', 'CEO', 'Chief Executive Officer', 'EXECUTIVE', 'CEO', 3, 'owner');

-- Shadow Council (clearance 4, covert)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, is_covert, reports_to) VALUES
  ('spectre-ops',    'Spectre-Ops',    'SHADOW_COUNCIL', 'Shadow Agent — Operations',  'SHADOW_COUNCIL', 'SHADOW', 4, true, 'ceo'),
  ('spectre-tech',   'Spectre-Tech',   'SHADOW_COUNCIL', 'Shadow Agent — Technology',  'SHADOW_COUNCIL', 'SHADOW', 4, true, 'ceo'),
  ('spectre-signal', 'Spectre-Signal', 'SHADOW_COUNCIL', 'Shadow Agent — Marketing',   'SHADOW_COUNCIL', 'SHADOW', 4, true, 'ceo'),
  ('spectre-ledger', 'Spectre-Ledger', 'SHADOW_COUNCIL', 'Shadow Agent — Finance',     'SHADOW_COUNCIL', 'SHADOW', 4, true, 'ceo'),
  ('spectre-muse',   'Spectre-Muse',   'SHADOW_COUNCIL', 'Shadow Agent — Creative',    'SHADOW_COUNCIL', 'SHADOW', 4, true, 'ceo'),
  ('spectre-scales', 'Spectre-Scales', 'SHADOW_COUNCIL', 'Shadow Agent — Legal',       'SHADOW_COUNCIL', 'SHADOW', 4, true, 'ceo');

-- C-Suite Chiefs (clearance 2)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to) VALUES
  ('coo', 'COO', 'COO', 'Chief Operations Officer', 'OPERATIONS',  'CHIEF', 2, 'ceo'),
  ('cto', 'CTO', 'CTO', 'Chief Technology Officer', 'TECHNOLOGY',  'CHIEF', 2, 'ceo'),
  ('cmo', 'CMO', 'CMO', 'Chief Marketing Officer',  'MARKETING',   'CHIEF', 2, 'ceo'),
  ('cfo', 'CFO', 'CFO', 'Chief Financial Officer',  'FINANCE',     'CHIEF', 2, 'ceo'),
  ('cco', 'CCO', 'CCO', 'Chief Creative Officer',   'CREATIVE',    'CHIEF', 2, 'ceo'),
  ('cc',  'CC',  'CC',  'Chief Counsel',            'LEGAL',       'CHIEF', 2, 'ceo');

-- COO Subagents (clearance 1)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to) VALUES
  ('project-manager',    'Project Manager',    'SUBAGENT', 'Project Manager',        'OPERATIONS', 'SUBAGENT', 1, 'coo'),
  ('process-automation', 'Process Automation', 'SUBAGENT', 'Process Automation',     'OPERATIONS', 'SUBAGENT', 1, 'coo'),
  ('quality-assurance',  'Quality Assurance',  'SUBAGENT', 'Quality Assurance',      'OPERATIONS', 'SUBAGENT', 1, 'coo'),
  ('vendor-partnerships','Vendor & Partnerships','SUBAGENT','Vendor & Partnerships',  'OPERATIONS', 'SUBAGENT', 1, 'coo'),
  ('customer-success',   'Customer Success',   'SUBAGENT', 'Customer Success',       'OPERATIONS', 'SUBAGENT', 1, 'coo'),
  ('hr-people-ops',      'HR & People Ops',    'SUBAGENT', 'HR & People Ops',        'OPERATIONS', 'SUBAGENT', 1, 'coo');

-- CTO Subagents (clearance 1)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to) VALUES
  ('lead-engineer',    'Lead Engineer',    'SUBAGENT', 'Lead Engineer',         'TECHNOLOGY', 'SUBAGENT', 1, 'cto'),
  ('devops-infra',     'DevOps / Infra',   'SUBAGENT', 'DevOps / Infrastructure','TECHNOLOGY', 'SUBAGENT', 1, 'cto'),
  ('security',         'Security',         'SUBAGENT', 'Security',              'TECHNOLOGY', 'SUBAGENT', 1, 'cto'),
  ('database-admin',   'Database Admin',   'SUBAGENT', 'Database Admin',        'TECHNOLOGY', 'SUBAGENT', 1, 'cto'),
  ('frontend-engineer','Frontend Engineer','SUBAGENT', 'Frontend Engineer',     'TECHNOLOGY', 'SUBAGENT', 1, 'cto'),
  ('api-architect',    'API Architect',    'SUBAGENT', 'API Architect',         'TECHNOLOGY', 'SUBAGENT', 1, 'cto'),
  ('qa-engineer',      'QA Engineer',      'SUBAGENT', 'QA Engineer',           'TECHNOLOGY', 'SUBAGENT', 1, 'cto');

-- CMO Subagents (clearance 1)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to) VALUES
  ('seo-strategist',      'SEO Strategist',      'SUBAGENT', 'SEO Strategist',      'MARKETING', 'SUBAGENT', 1, 'cmo'),
  ('content-marketer',    'Content Marketer',    'SUBAGENT', 'Content Marketer',    'MARKETING', 'SUBAGENT', 1, 'cmo'),
  ('social-media-manager','Social Media Manager','SUBAGENT', 'Social Media Manager','MARKETING', 'SUBAGENT', 1, 'cmo'),
  ('growth-hacker',       'Growth Hacker',       'SUBAGENT', 'Growth Hacker',       'MARKETING', 'SUBAGENT', 1, 'cmo'),
  ('analytics-insights',  'Analytics & Insights','SUBAGENT', 'Analytics & Insights','MARKETING', 'SUBAGENT', 1, 'cmo'),
  ('community-manager',   'Community Manager',   'SUBAGENT', 'Community Manager',   'MARKETING', 'SUBAGENT', 1, 'cmo');

-- CFO Subagents (clearance 1)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to) VALUES
  ('accountant',       'Accountant',       'SUBAGENT', 'Accountant',       'FINANCE', 'SUBAGENT', 1, 'cfo'),
  ('financial-analyst','Financial Analyst','SUBAGENT', 'Financial Analyst','FINANCE', 'SUBAGENT', 1, 'cfo'),
  ('budget-controller','Budget Controller','SUBAGENT', 'Budget Controller','FINANCE', 'SUBAGENT', 1, 'cfo'),
  ('revenue-ops',      'Revenue Ops',      'SUBAGENT', 'Revenue Ops',      'FINANCE', 'SUBAGENT', 1, 'cfo'),
  ('tax-compliance',   'Tax & Compliance', 'SUBAGENT', 'Tax & Compliance', 'FINANCE', 'SUBAGENT', 1, 'cfo'),
  ('treasury',         'Treasury',         'SUBAGENT', 'Treasury',         'FINANCE', 'SUBAGENT', 1, 'cfo');

-- CCO Subagents (clearance 1)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to) VALUES
  ('brand-designer',    'Brand Designer',    'SUBAGENT', 'Brand Designer',    'CREATIVE', 'SUBAGENT', 1, 'cco'),
  ('ui-ux-designer',    'UI/UX Designer',    'SUBAGENT', 'UI/UX Designer',    'CREATIVE', 'SUBAGENT', 1, 'cco'),
  ('copywriter',        'Copywriter',        'SUBAGENT', 'Copywriter',        'CREATIVE', 'SUBAGENT', 1, 'cco'),
  ('video-producer',    'Video Producer',    'SUBAGENT', 'Video Producer',    'CREATIVE', 'SUBAGENT', 1, 'cco'),
  ('illustrator',       'Illustrator',       'SUBAGENT', 'Illustrator',       'CREATIVE', 'SUBAGENT', 1, 'cco'),
  ('creative-strategist','Creative Strategist','SUBAGENT','Creative Strategist','CREATIVE','SUBAGENT', 1, 'cco');

-- CC Subagents (clearance 1)
INSERT INTO agents (agent_id, name, role_key, role, department, agent_type, clearance, reports_to) VALUES
  ('contract-attorney',  'Contract Attorney',  'SUBAGENT', 'Contract Attorney',  'LEGAL', 'SUBAGENT', 1, 'cc'),
  ('ip-counsel',         'IP Counsel',         'SUBAGENT', 'IP Counsel',         'LEGAL', 'SUBAGENT', 1, 'cc'),
  ('compliance-officer', 'Compliance Officer', 'SUBAGENT', 'Compliance Officer', 'LEGAL', 'SUBAGENT', 1, 'cc'),
  ('privacy-counsel',    'Privacy Counsel',    'SUBAGENT', 'Privacy Counsel',    'LEGAL', 'SUBAGENT', 1, 'cc'),
  ('litigation-support', 'Litigation Support', 'SUBAGENT', 'Litigation Support', 'LEGAL', 'SUBAGENT', 1, 'cc'),
  ('corporate-governance','Corporate Governance','SUBAGENT','Corporate Governance','LEGAL','SUBAGENT', 1, 'cc');

-- ============================================================
-- SUBAGENT PERMISSIONS
-- Each subagent gets WRITE on their primary path, READ on the rest of their zone.
-- They also get READ on SHARED zone (via no specific entry needed — their role_key
-- 'SUBAGENT' has no zone-level entry, so we give them agent_permissions).
-- ============================================================

-- All subagents: READ on SHARED (via agent_permissions granted by their chief)
INSERT INTO agent_permissions (agent_id, zone_id, access, granted_by)
SELECT a.agent_id, z.id, 'READ', a.reports_to
FROM agents a, zones z
WHERE a.agent_type = 'SUBAGENT' AND z.name = 'SHARED';

-- All subagents: READ on their own department zone (zone-level)
INSERT INTO agent_permissions (agent_id, zone_id, access, granted_by)
SELECT a.agent_id, z.id, 'READ', a.reports_to
FROM agents a
JOIN zones z ON z.name = CASE a.department
  WHEN 'OPERATIONS' THEN 'OPERATIONS'
  WHEN 'TECHNOLOGY' THEN 'TECHNOLOGY'
  WHEN 'MARKETING'  THEN 'MARKETING'
  WHEN 'FINANCE'    THEN 'FINANCE'
  WHEN 'CREATIVE'   THEN 'CREATIVE'
  WHEN 'LEGAL'      THEN 'LEGAL'
  ELSE NULL
END
WHERE a.agent_type = 'SUBAGENT' AND z.name IS NOT NULL;

-- Subagent primary WRITE paths (scoped write access per role)
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT a.agent_id, zp.zone_id, zp.id, 'WRITE', a.reports_to
FROM agents a
JOIN zones z ON true
JOIN zone_paths zp ON zp.zone_id = z.id
WHERE (a.agent_id, z.name, zp.path) IN (
  -- COO subagents
  ('project-manager',     'OPERATIONS', 'projects'),
  ('process-automation',  'OPERATIONS', 'processes'),
  ('quality-assurance',   'OPERATIONS', 'quality'),
  ('vendor-partnerships', 'OPERATIONS', 'vendors'),
  ('customer-success',    'OPERATIONS', 'customers'),
  ('hr-people-ops',       'OPERATIONS', 'hr'),
  -- CTO subagents
  ('lead-engineer',       'TECHNOLOGY', 'codebase'),
  ('devops-infra',        'TECHNOLOGY', 'infrastructure'),
  ('security',            'TECHNOLOGY', 'security'),
  ('database-admin',      'TECHNOLOGY', 'databases'),
  ('frontend-engineer',   'TECHNOLOGY', 'codebase'),
  ('api-architect',       'TECHNOLOGY', 'apis'),
  ('qa-engineer',         'TECHNOLOGY', 'testing'),
  -- CMO subagents
  ('seo-strategist',       'MARKETING', 'content'),
  ('content-marketer',     'MARKETING', 'content'),
  ('social-media-manager', 'MARKETING', 'social'),
  ('growth-hacker',        'MARKETING', 'growth'),
  ('analytics-insights',   'MARKETING', 'analytics'),
  ('community-manager',    'MARKETING', 'community'),
  -- CFO subagents
  ('accountant',        'FINANCE', 'accounting'),
  ('financial-analyst', 'FINANCE', 'forecasts'),
  ('budget-controller', 'FINANCE', 'budgets'),
  ('revenue-ops',       'FINANCE', 'revenue'),
  ('tax-compliance',    'FINANCE', 'tax'),
  ('treasury',          'FINANCE', 'treasury'),
  -- CCO subagents
  ('brand-designer',     'CREATIVE', 'brand'),
  ('ui-ux-designer',     'CREATIVE', 'design'),
  ('copywriter',         'CREATIVE', 'copy'),
  ('video-producer',     'CREATIVE', 'media'),
  ('illustrator',        'CREATIVE', 'media'),
  ('creative-strategist','CREATIVE', 'briefs'),
  -- CC subagents
  ('contract-attorney',   'LEGAL', 'contracts'),
  ('ip-counsel',          'LEGAL', 'ip'),
  ('compliance-officer',  'LEGAL', 'compliance'),
  ('privacy-counsel',     'LEGAL', 'privacy'),
  ('litigation-support',  'LEGAL', 'litigation'),
  ('corporate-governance','LEGAL', 'governance')
);

-- Special subagent cross-zone permissions
-- brand-designer and illustrator can WRITE to SHARED/brand-assets
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT a.agent_id, zp.zone_id, zp.id, 'WRITE', 'cco'
FROM agents a, zones z, zone_paths zp
WHERE a.agent_id IN ('brand-designer', 'illustrator')
  AND z.name = 'SHARED' AND zp.zone_id = z.id AND zp.path = 'brand-assets'
ON CONFLICT DO NOTHING;

-- api-architect can WRITE to SHARED/api-docs
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT 'api-architect', zp.zone_id, zp.id, 'WRITE', 'cto'
FROM zones z, zone_paths zp
WHERE z.name = 'SHARED' AND zp.zone_id = z.id AND zp.path = 'api-docs'
ON CONFLICT DO NOTHING;

-- financial-analyst can WRITE to SHARED/financial-summary
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT 'financial-analyst', zp.zone_id, zp.id, 'WRITE', 'cfo'
FROM zones z, zone_paths zp
WHERE z.name = 'SHARED' AND zp.zone_id = z.id AND zp.path = 'financial-summary'
ON CONFLICT DO NOTHING;

-- compliance-officer can WRITE to SHARED/compliance-policies
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT 'compliance-officer', zp.zone_id, zp.id, 'WRITE', 'cc'
FROM zones z, zone_paths zp
WHERE z.name = 'SHARED' AND zp.zone_id = z.id AND zp.path = 'compliance-policies'
ON CONFLICT DO NOTHING;

-- security subagent can WRITE to SHARED/security-guidelines
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT 'security', zp.zone_id, zp.id, 'WRITE', 'cto'
FROM zones z, zone_paths zp
WHERE z.name = 'SHARED' AND zp.zone_id = z.id AND zp.path = 'security-guidelines'
ON CONFLICT DO NOTHING;

-- customer-success can WRITE to SHARED/customer-feedback
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT 'customer-success', zp.zone_id, zp.id, 'WRITE', 'coo'
FROM zones z, zone_paths zp
WHERE z.name = 'SHARED' AND zp.zone_id = z.id AND zp.path = 'customer-feedback'
ON CONFLICT DO NOTHING;

-- ui-ux-designer and frontend-engineer: READ+WRITE on SHARED/design-handoff (bidirectional)
INSERT INTO agent_permissions (agent_id, zone_id, path_id, access, granted_by)
SELECT a.agent_id, zp.zone_id, zp.id, 'WRITE', chief
FROM (VALUES
  ('ui-ux-designer',    'cco'),
  ('frontend-engineer', 'cto')
) AS r(agent_id, chief)
CROSS JOIN zones z
JOIN zone_paths zp ON zp.zone_id = z.id AND zp.path = 'design-handoff'
JOIN agents a ON a.agent_id = r.agent_id
WHERE z.name = 'SHARED'
ON CONFLICT DO NOTHING;

-- ============================================================
-- APPROVED FLOWS
-- ============================================================

INSERT INTO approved_flows (flow_name, source_role, zone_path_id, direction, description)
SELECT f.flow_name, f.source_role, zp.id, f.direction::flow_direction, f.description
FROM (VALUES
  ('BRAND-ASSETS',        'CCO',            'SHARED', 'brand-assets',        'ONE_WAY',        'Logos, icons, style assets, templates'),
  ('API-DOCUMENTATION',   'CTO',            'SHARED', 'api-docs',            'ONE_WAY',        'API specs, endpoint docs, integration guides'),
  ('FINANCIAL-SUMMARY',   'CFO',            'SHARED', 'financial-summary',   'ONE_WAY',        'Monthly P&L summary, budget status, cash position'),
  ('COMPLIANCE-POLICIES', 'CC',             'SHARED', 'compliance-policies', 'ONE_WAY',        'Compliance policies, security requirements, legal guidelines'),
  ('PRODUCT-ROADMAP',     'CEO',            'SHARED', 'product-roadmap',     'ONE_WAY',        'Product roadmap, priorities, OKRs'),
  ('SECURITY-GUIDELINES', 'CTO',            'SHARED', 'security-guidelines', 'ONE_WAY',        'Security policies, best practices, incident procedures'),
  ('CUSTOMER-FEEDBACK',   'COO',            'SHARED', 'customer-feedback',   'ONE_WAY',        'Aggregated customer feedback, feature requests, pain points'),
  ('DESIGN-HANDOFF',      'CCO',            'SHARED', 'design-handoff',      'BIDIRECTIONAL',  'Design specs, wireframes, prototypes, asset exports'),
  ('LEGAL-REVIEW',        'ANY_DEPARTMENT', 'SHARED', 'legal-review',        'BIDIRECTIONAL',  'Documents, contracts, content requiring legal review')
) AS f(flow_name, source_role, zone_name, path, direction, description)
JOIN zones z ON z.name = f.zone_name::zone_name
JOIN zone_paths zp ON zp.zone_id = z.id AND zp.path = f.path;

-- Flow consumers
INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, c.role FROM approved_flows f
CROSS JOIN (VALUES ('COO'), ('CTO'), ('CMO'), ('CFO'), ('CCO'), ('CC'), ('CEO')) AS c(role)
WHERE f.flow_name = 'API-DOCUMENTATION';

INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, c.role FROM approved_flows f
CROSS JOIN (VALUES ('COO'), ('CTO'), ('CMO'), ('CFO'), ('CCO'), ('CC'), ('CEO')) AS c(role)
WHERE f.flow_name = 'COMPLIANCE-POLICIES';

INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, c.role FROM approved_flows f
CROSS JOIN (VALUES ('COO'), ('CTO'), ('CMO'), ('CFO'), ('CCO'), ('CC'), ('CEO')) AS c(role)
WHERE f.flow_name = 'PRODUCT-ROADMAP';

INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, c.role FROM approved_flows f
CROSS JOIN (VALUES ('COO'), ('CTO'), ('CMO'), ('CFO'), ('CCO'), ('CC'), ('CEO')) AS c(role)
WHERE f.flow_name = 'SECURITY-GUIDELINES';

INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, c.role FROM approved_flows f
CROSS JOIN (VALUES ('CMO'), ('CTO'), ('CCO')) AS c(role)
WHERE f.flow_name IN ('BRAND-ASSETS', 'CUSTOMER-FEEDBACK');

INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, c.role FROM approved_flows f
CROSS JOIN (VALUES ('CEO'), ('COO')) AS c(role)
WHERE f.flow_name = 'FINANCIAL-SUMMARY';

INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, 'CTO' FROM approved_flows f WHERE f.flow_name = 'DESIGN-HANDOFF';
INSERT INTO flow_consumers (flow_id, role)
SELECT f.id, 'CC'  FROM approved_flows f WHERE f.flow_name = 'LEGAL-REVIEW';
