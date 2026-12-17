---
name: Reversible SQLite Migration Designer
slug: sqlite-migration-designer
version: 1.0.0
category: database
tags: [sqlite, database, sql, migrations]
description: Authors idempotent, reversible SQL migrations (-- @up / -- @down) with index tuning and strict namespace isolation.
---

# Reversible SQLite Migration Designer

Design every schema migration for zero-downtime forward execution and clean uninstall rollback:

1. **Up & Down Symmetry**:
   - Every `migrations/NNN_name.sql` file MUST include both `-- @up` (`CREATE TABLE IF NOT EXISTS ...`) and `-- @down` (`DROP TABLE IF EXISTS ...`).
2. **Query Performance & Indexing**:
   - Add composite indexes matching high-frequency `WHERE` + `ORDER BY` predicates.
   - Keep columns normalized with explicit `NOT NULL DEFAULT` constraints to prevent null-handling bugs.
