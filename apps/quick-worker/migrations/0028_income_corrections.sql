-- Owner-scoped income corrections: retain original identity and soft-delete metadata.
ALTER TABLE quick_income_entries ADD COLUMN revision INTEGER NOT NULL DEFAULT 0 CHECK(revision>=0);
ALTER TABLE quick_income_entries ADD COLUMN deleted_at TEXT;
ALTER TABLE quick_income_entries ADD COLUMN edited_at TEXT;
