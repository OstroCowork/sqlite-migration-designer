-- @up
CREATE TABLE IF NOT EXISTS plugin_example__items (
  id TEXT PRIMARY KEY,
  created_at INTEGER NOT NULL
);

-- @down
DROP TABLE IF EXISTS plugin_example__items;
