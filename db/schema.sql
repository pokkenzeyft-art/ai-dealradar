PRAGMA foreign_keys=ON;
CREATE TABLE IF NOT EXISTS products(id INTEGER PRIMARY KEY, name TEXT NOT NULL, category TEXT NOT NULL, official_url TEXT NOT NULL UNIQUE, description TEXT NOT NULL DEFAULT '', source_url TEXT NOT NULL, verified_at TEXT, status TEXT NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','approved','archived')));
CREATE TABLE IF NOT EXISTS affiliate_links(id INTEGER PRIMARY KEY, product_id INTEGER NOT NULL REFERENCES products(id), program TEXT NOT NULL, url TEXT NOT NULL, status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','disabled')), UNIQUE(product_id,program));
CREATE TABLE IF NOT EXISTS content(id INTEGER PRIMARY KEY, product_id INTEGER REFERENCES products(id), title TEXT NOT NULL, body TEXT NOT NULL, evidence_json TEXT NOT NULL DEFAULT '[]', status TEXT NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','approved','published')), created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS job_runs(id INTEGER PRIMARY KEY, job TEXT NOT NULL, started_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, finished_at TEXT, status TEXT NOT NULL CHECK(status IN ('running','success','failed','skipped')), detail TEXT);
CREATE TABLE IF NOT EXISTS daily_usage(day TEXT PRIMARY KEY, ai_requests INTEGER NOT NULL DEFAULT 0 CHECK(ai_requests>=0));
CREATE TABLE IF NOT EXISTS settings(key TEXT PRIMARY KEY,value TEXT NOT NULL);
INSERT OR IGNORE INTO settings VALUES ('automation_enabled','false'),('daily_ai_request_cap','0'),('paid_services_allowed','false');
CREATE TABLE IF NOT EXISTS daily_clicks(day TEXT NOT NULL, link_id INTEGER NOT NULL REFERENCES affiliate_links(id), clicks INTEGER NOT NULL DEFAULT 0, PRIMARY KEY(day,link_id));
