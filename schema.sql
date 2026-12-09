-- Reserved for a future authenticated cloud sync implementation.
CREATE TABLE IF NOT EXISTS user_backups (owner_id TEXT PRIMARY KEY, payload TEXT NOT NULL, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS et_accounts (id TEXT PRIMARY KEY, username TEXT UNIQUE NOT NULL, salt TEXT NOT NULL, pw TEXT NOT NULL, payload TEXT NOT NULL DEFAULT 'null', revision INTEGER NOT NULL DEFAULT 0);
CREATE TABLE IF NOT EXISTS et_sessions (token TEXT PRIMARY KEY, owner TEXT NOT NULL REFERENCES et_accounts(id), expires INTEGER NOT NULL);
CREATE INDEX IF NOT EXISTS et_sessions_owner ON et_sessions(owner);
CREATE TABLE IF NOT EXISTS et_attempts (bucket TEXT PRIMARY KEY, n INTEGER NOT NULL);
