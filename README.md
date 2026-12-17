# Reversible SQLite Migration Designer (`sqlite-migration-designer`)

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](https://www.apache.org/licenses/LICENSE-2.0)
[![Version](https://img.shields.io/badge/Version-v1.0.0-brightgreen.svg)](./CHANGELOG.md)
[![Type](https://img.shields.io/badge/Type-skills-7c3aed.svg)](https://marketplace.ostrojs.com/skills/sqlite-migration-designer)
[![Category](https://img.shields.io/badge/Category-database-f59e0b.svg)](https://marketplace.ostrojs.com/skills/sqlite-migration-designer)
[![Marketplace](https://img.shields.io/badge/Marketplace-Ostro%20Cowork-0ea5e9.svg)](https://marketplace.ostrojs.com/skills/sqlite-migration-designer)
[![Team](https://img.shields.io/badge/Team-%40OstroCowork%2Fskills-1f2937.svg)](https://github.com/OstroCowork/sqlite-migration-designer)

Authors idempotent, reversible SQL migrations (`-- @up` / `-- @down`) with index tuning and strict namespace isolation.

---

## Package Files

| File | Purpose |
| :--- | :--- |
| [`ostro.manifest.json`](./ostro.manifest.json) | Canonical skill package manifest, governance metadata, and repository links |
| [`SKILL.md`](./SKILL.md) | Primary skill instructions, frontmatter metadata, and SQLite migration design rules |
| [`references/migration-template.sql`](./references/migration-template.sql) | Canonical `-- @up` / `-- @down` reversible SQLite table template (`plugin_example__items`) |
| [`CHANGELOG.md`](./CHANGELOG.md) | Release history (`1.0.0` baseline) |
| [`README.md`](./README.md) | Package overview and documentation |

---

## Scope & Activation

- **Extension Type:** `skills`
- **Category:** `database`
- **Publisher Tier:** `official_default`
- **Audience:** `agent_callable`
- **Removable:** `true`
- **Activation Tags:** `sqlite`, `database`, `sql`, `migrations`

---

## Core Rules & Checklists (`SKILL.md`)

Design every schema migration for zero-downtime forward execution and clean uninstall rollback:

1. **Up & Down Symmetry**
   - Every `migrations/NNN_name.sql` file MUST include both `-- @up` (`CREATE TABLE IF NOT EXISTS ...`) and `-- @down` (`DROP TABLE IF EXISTS ...`).
2. **Query Performance & Indexing**
   - Add composite indexes matching high-frequency `WHERE` + `ORDER BY` predicates.
   - Keep columns normalized with explicit `NOT NULL DEFAULT` constraints to prevent null-handling bugs.

---

## Included References (`references/`)

- **[`references/migration-template.sql`](./references/migration-template.sql)** — Starter SQLite migration template demonstrating `plugin_<slug>__` table isolation with `-- @up` (`CREATE TABLE IF NOT EXISTS plugin_example__items`) and `-- @down` (`DROP TABLE IF EXISTS plugin_example__items`).

---

## Install & Links

- **Ostro Marketplace:** [https://marketplace.ostrojs.com/skills/sqlite-migration-designer](https://marketplace.ostrojs.com/skills/sqlite-migration-designer)
- **Repository:** [https://github.com/OstroCowork/sqlite-migration-designer](https://github.com/OstroCowork/sqlite-migration-designer)
- **Issues:** [https://github.com/OstroCowork/sqlite-migration-designer/issues](https://github.com/OstroCowork/sqlite-migration-designer/issues)

---

Copyright © 2026 Amar Kumar Singh (OstroJS / Ostro Cowork) — Apache-2.0
