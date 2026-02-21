-- INIT SCHEMA migration generated 2026-02-21T22:32:00Z
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- companies
CREATE TABLE IF NOT EXISTS companies (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  website text,
  industry text,
  description text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz
);

-- contacts
CREATE TABLE IF NOT EXISTS contacts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id uuid REFERENCES companies(id) ON DELETE SET NULL,
  name text,
  role text,
  email text,
  phone text,
  notes text,
  created_at timestamptz DEFAULT now()
);

-- sources
CREATE TABLE IF NOT EXISTS sources (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  type text,
  url text,
  author text,
  retrieved_at timestamptz DEFAULT now(),
  notes text
);

-- research_entries
CREATE TABLE IF NOT EXISTS research_entries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id uuid REFERENCES companies(id) ON DELETE CASCADE,
  contact_id uuid REFERENCES contacts(id),
  title text,
  body text,
  source_id uuid REFERENCES sources(id),
  published_at timestamptz,
  created_by text,
  created_at timestamptz DEFAULT now()
);

-- attachments
CREATE TABLE IF NOT EXISTS attachments (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  research_entry_id uuid REFERENCES research_entries(id) ON DELETE CASCADE,
  filename text,
  mime text,
  url text,
  created_at timestamptz DEFAULT now()
);

-- audits
CREATE TABLE IF NOT EXISTS audits (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  table_name text NOT NULL,
  record_id uuid,
  action text NOT NULL,
  actor text,
  diff jsonb,
  created_at timestamptz DEFAULT now()
);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_companies_created_at ON companies(created_at);
CREATE INDEX IF NOT EXISTS idx_contacts_company_id ON contacts(company_id);
CREATE INDEX IF NOT EXISTS idx_research_company_id ON research_entries(company_id);
CREATE INDEX IF NOT EXISTS idx_research_created_at ON research_entries(created_at);
CREATE INDEX IF NOT EXISTS idx_sources_retrieved_at ON sources(retrieved_at);
