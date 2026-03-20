-- OpenClaw Central Nexus — PostgreSQL Schema
-- Based on infrastructure/CENTRAL-NEXUS-DATABASE.md

-- ============================================================
-- ENUMS
-- ============================================================

CREATE TYPE access_level AS ENUM ('X', 'READ', 'WRITE', 'ADMIN', 'OWNER');

CREATE TYPE agent_type AS ENUM ('OWNER', 'CEO', 'CHIEF', 'SHADOW', 'SUBAGENT');

CREATE TYPE department AS ENUM (
  'EXECUTIVE',
  'OPERATIONS',
  'TECHNOLOGY',
  'MARKETING',
  'FINANCE',
  'CREATIVE',
  'LEGAL',
  'SHADOW_COUNCIL'
);

CREATE TYPE zone_name AS ENUM (
  'EXECUTIVE',
  'OPERATIONS',
  'TECHNOLOGY',
  'MARKETING',
  'FINANCE',
  'CREATIVE',
  'LEGAL',
  'SHARED',
  'AUDIT',
  'SYSTEM'
);

CREATE TYPE data_classification AS ENUM (
  'PUBLIC',
  'INTERNAL',
  'CONFIDENTIAL',
  'SECRET',
  'OWNER_ONLY'
);

CREATE TYPE audit_action AS ENUM (
  'READ',
  'WRITE',
  'QUERY',
  'SCHEMA_CHANGE',
  'ACCESS_DENIED',
  'ACCESS_GRANTED'
);

CREATE TYPE flow_direction AS ENUM ('ONE_WAY', 'BIDIRECTIONAL');

CREATE TYPE request_status AS ENUM ('PENDING', 'APPROVED', 'DENIED');

CREATE TYPE incident_status AS ENUM ('OPEN', 'INVESTIGATING', 'CONTAINED', 'RESOLVED');

-- ============================================================
-- AGENTS
-- ============================================================

CREATE TABLE agents (
  id          SERIAL PRIMARY KEY,
  agent_id    TEXT UNIQUE NOT NULL,         -- e.g. 'ceo', 'spectre-ops', 'lead-engineer'
  name        TEXT NOT NULL,
  role_key    TEXT NOT NULL,                -- used for role_permissions lookup: 'CEO', 'CTO', 'SHADOW_COUNCIL', etc.
  role        TEXT NOT NULL,                -- human-readable title
  department  department NOT NULL,
  agent_type  agent_type NOT NULL,
  clearance   SMALLINT NOT NULL CHECK (clearance BETWEEN 0 AND 5),
  is_active   BOOLEAN NOT NULL DEFAULT true,
  is_covert   BOOLEAN NOT NULL DEFAULT false,
  reports_to  TEXT REFERENCES agents(agent_id),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- ZONES & PATHS
-- ============================================================

CREATE TABLE zones (
  id              SERIAL PRIMARY KEY,
  name            zone_name UNIQUE NOT NULL,
  description     TEXT,
  classification  data_classification NOT NULL DEFAULT 'CONFIDENTIAL'
);

CREATE TABLE zone_paths (
  id              SERIAL PRIMARY KEY,
  zone_id         INTEGER NOT NULL REFERENCES zones(id) ON DELETE CASCADE,
  path            TEXT NOT NULL,        -- e.g. 'ceo-directives', 'shadow-council'
  description     TEXT,
  classification  data_classification,  -- overrides zone default when set
  UNIQUE(zone_id, path)
);

-- ============================================================
-- PERMISSIONS
-- ============================================================

-- Base permissions by role (covers all chiefs and special roles)
-- path_id NULL = applies to the entire zone
CREATE TABLE role_permissions (
  id          SERIAL PRIMARY KEY,
  role_name   TEXT NOT NULL,
  zone_id     INTEGER NOT NULL REFERENCES zones(id),
  path_id     INTEGER REFERENCES zone_paths(id),
  access      access_level NOT NULL DEFAULT 'X',
  UNIQUE(role_name, zone_id, COALESCE(path_id, -1))
);

-- Agent-specific overrides — used for subagents scoped to a specific path,
-- or for temporary/exceptional access grants
CREATE TABLE agent_permissions (
  id          SERIAL PRIMARY KEY,
  agent_id    TEXT NOT NULL REFERENCES agents(agent_id),
  zone_id     INTEGER NOT NULL REFERENCES zones(id),
  path_id     INTEGER REFERENCES zone_paths(id),
  access      access_level NOT NULL,
  granted_by  TEXT NOT NULL REFERENCES agents(agent_id),
  expires_at  TIMESTAMPTZ,              -- NULL = permanent
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(agent_id, zone_id, COALESCE(path_id, -1))
);

-- ============================================================
-- APPROVED DATA FLOWS
-- ============================================================

CREATE TABLE approved_flows (
  id            SERIAL PRIMARY KEY,
  flow_name     TEXT UNIQUE NOT NULL,   -- e.g. 'BRAND-ASSETS', 'API-DOCUMENTATION'
  source_role   TEXT NOT NULL,
  zone_path_id  INTEGER NOT NULL REFERENCES zone_paths(id),
  direction     flow_direction NOT NULL DEFAULT 'ONE_WAY',
  description   TEXT,
  approved_by   TEXT NOT NULL DEFAULT 'ceo',
  is_active     BOOLEAN NOT NULL DEFAULT true,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE flow_consumers (
  id       SERIAL PRIMARY KEY,
  flow_id  INTEGER NOT NULL REFERENCES approved_flows(id),
  role     TEXT NOT NULL,
  UNIQUE(flow_id, role)
);

-- ============================================================
-- ACCESS REQUESTS
-- ============================================================

CREATE TABLE access_requests (
  id               SERIAL PRIMARY KEY,
  requester_id     TEXT NOT NULL REFERENCES agents(agent_id),
  zone_id          INTEGER NOT NULL REFERENCES zones(id),
  path_id          INTEGER REFERENCES zone_paths(id),
  requested_level  access_level NOT NULL,
  reason           TEXT NOT NULL,
  is_temporary     BOOLEAN NOT NULL DEFAULT false,
  expires_at       TIMESTAMPTZ,
  status           request_status NOT NULL DEFAULT 'PENDING',
  reviewed_by      TEXT REFERENCES agents(agent_id),
  reviewed_at      TIMESTAMPTZ,
  requires_owner   BOOLEAN NOT NULL DEFAULT false,
  created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- AUDIT LOG (IMMUTABLE)
-- ============================================================

CREATE TABLE audit_log (
  id               BIGSERIAL PRIMARY KEY,
  ts               TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  agent_id         TEXT NOT NULL,
  agent_role       TEXT NOT NULL,
  department       TEXT NOT NULL,
  action           audit_action NOT NULL,
  zone             zone_name NOT NULL,
  path             TEXT,
  data_summary     TEXT,
  authorization    TEXT,
  session_context  TEXT,
  -- Shadow Council access is logged separately; visible only to CEO and Owner
  is_shadow        BOOLEAN NOT NULL DEFAULT false
);

-- Prevent any mutation of audit records
CREATE RULE audit_no_update AS ON UPDATE TO audit_log DO INSTEAD NOTHING;
CREATE RULE audit_no_delete AS ON DELETE TO audit_log DO INSTEAD NOTHING;

-- ============================================================
-- SECURITY INCIDENTS
-- ============================================================

CREATE TABLE incidents (
  id           SERIAL PRIMARY KEY,
  -- 1=accidental, 2=repeated attempts, 3=successful unauthorized, 4=exfiltration
  severity     SMALLINT NOT NULL CHECK (severity BETWEEN 1 AND 4),
  detected_by  TEXT REFERENCES agents(agent_id),
  agent_id     TEXT,                    -- the agent involved (if known)
  description  TEXT NOT NULL,
  zone         zone_name,
  path         TEXT,
  status       incident_status NOT NULL DEFAULT 'OPEN',
  resolved_at  TIMESTAMPTZ,
  notes        TEXT,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- INDEXES
-- ============================================================

CREATE INDEX idx_audit_ts      ON audit_log(ts DESC);
CREATE INDEX idx_audit_agent   ON audit_log(agent_id);
CREATE INDEX idx_audit_zone    ON audit_log(zone);
CREATE INDEX idx_audit_action  ON audit_log(action);
CREATE INDEX idx_audit_shadow  ON audit_log(is_shadow) WHERE is_shadow = true;

CREATE INDEX idx_incidents_severity ON incidents(severity);
CREATE INDEX idx_incidents_status   ON incidents(status) WHERE status != 'RESOLVED';

CREATE INDEX idx_agent_perms_agent  ON agent_permissions(agent_id);
CREATE INDEX idx_role_perms_role    ON role_permissions(role_name);
CREATE INDEX idx_access_req_status  ON access_requests(status) WHERE status = 'PENDING';

-- ============================================================
-- PERMISSION CHECK FUNCTION
-- ============================================================

-- Returns the effective access_level for an agent on a zone/path.
-- Resolution order:
--   1. OWNER agent type → always 'OWNER'
--   2. agent_permissions (specific path) → use if found and not expired
--   3. agent_permissions (zone-level, path_id IS NULL) → use if found
--   4. role_permissions (specific path) → use if found
--   5. role_permissions (zone-level) → use if found
--   6. Default → 'X'
CREATE OR REPLACE FUNCTION check_permission(
  p_agent_id  TEXT,
  p_zone      zone_name,
  p_path      TEXT DEFAULT NULL
) RETURNS access_level
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
  v_agent_type  agent_type;
  v_role_key    TEXT;
  v_is_active   BOOLEAN;
  v_zone_id     INTEGER;
  v_path_id     INTEGER;
  v_access      access_level;
BEGIN
  SELECT agent_type, role_key, is_active
  INTO v_agent_type, v_role_key, v_is_active
  FROM agents WHERE agent_id = p_agent_id;

  IF NOT FOUND OR NOT v_is_active THEN
    RETURN 'X';
  END IF;

  IF v_agent_type = 'OWNER' THEN
    RETURN 'OWNER';
  END IF;

  SELECT id INTO v_zone_id FROM zones WHERE name = p_zone;

  IF p_path IS NOT NULL THEN
    SELECT id INTO v_path_id FROM zone_paths
    WHERE zone_id = v_zone_id AND path = p_path;
  END IF;

  -- Agent-specific override: specific path
  IF v_path_id IS NOT NULL THEN
    SELECT access INTO v_access FROM agent_permissions
    WHERE agent_id = p_agent_id
      AND zone_id = v_zone_id
      AND path_id = v_path_id
      AND (expires_at IS NULL OR expires_at > NOW());
    IF FOUND THEN RETURN v_access; END IF;
  END IF;

  -- Agent-specific override: zone-level
  SELECT access INTO v_access FROM agent_permissions
  WHERE agent_id = p_agent_id
    AND zone_id = v_zone_id
    AND path_id IS NULL
    AND (expires_at IS NULL OR expires_at > NOW());
  IF FOUND THEN RETURN v_access; END IF;

  -- Role permission: specific path
  IF v_path_id IS NOT NULL THEN
    SELECT access INTO v_access FROM role_permissions
    WHERE role_name = v_role_key
      AND zone_id = v_zone_id
      AND path_id = v_path_id;
    IF FOUND THEN RETURN v_access; END IF;
  END IF;

  -- Role permission: zone-level
  SELECT access INTO v_access FROM role_permissions
  WHERE role_name = v_role_key
    AND zone_id = v_zone_id
    AND path_id IS NULL;
  IF FOUND THEN RETURN v_access; END IF;

  RETURN 'X';
END;
$$;

-- Convenience: assert access or raise an exception (call before any DB operation)
CREATE OR REPLACE FUNCTION require_permission(
  p_agent_id  TEXT,
  p_zone      zone_name,
  p_path      TEXT,
  p_required  access_level
) RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
  v_level access_level;
  v_levels TEXT[] := ARRAY['X','READ','WRITE','ADMIN','OWNER'];
BEGIN
  v_level := check_permission(p_agent_id, p_zone, p_path);
  IF array_position(v_levels, v_level::TEXT) <
     array_position(v_levels, p_required::TEXT) THEN
    RAISE EXCEPTION 'ACCESS DENIED: agent % has % on %.% (required %)',
      p_agent_id, v_level, p_zone, p_path, p_required;
  END IF;
END;
$$;
