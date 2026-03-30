-- FlowPhoto Database Schema
-- Cloudflare D1 (SQLite)

-- Users table
CREATE TABLE IF NOT EXISTS users (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE,
  password_hash TEXT NOT NULL,
  role TEXT NOT NULL CHECK(role IN ('admin', 'user')),
  col_id TEXT,
  color TEXT,
  active BOOLEAN DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Columns (Setores) table
CREATE TABLE IF NOT EXISTS columns (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  color TEXT NOT NULL,
  order_index INTEGER,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Brands table
CREATE TABLE IF NOT EXISTS brands (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Cards table
CREATE TABLE IF NOT EXISTS cards (
  id TEXT PRIMARY KEY,
  ref TEXT NOT NULL UNIQUE,
  brand_id TEXT NOT NULL,
  col_id TEXT,
  user_id TEXT,
  image_url TEXT,
  color_hex TEXT,
  color_name TEXT,
  inactive BOOLEAN DEFAULT 0,
  inactive_ts DATETIME,
  inactive_by TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (brand_id) REFERENCES brands(id),
  FOREIGN KEY (col_id) REFERENCES columns(id),
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (inactive_by) REFERENCES users(id)
);

-- Card History table
CREATE TABLE IF NOT EXISTS card_history (
  id TEXT PRIMARY KEY,
  card_id TEXT NOT NULL,
  from_col_id TEXT,
  to_col_id TEXT,
  user_id TEXT NOT NULL,
  action TEXT NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (card_id) REFERENCES cards(id),
  FOREIGN KEY (from_col_id) REFERENCES columns(id),
  FOREIGN KEY (to_col_id) REFERENCES columns(id),
  FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Notifications table
CREATE TABLE IF NOT EXISTS notifications (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  type TEXT NOT NULL,
  title TEXT NOT NULL,
  message TEXT,
  card_id TEXT,
  read BOOLEAN DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (card_id) REFERENCES cards(id)
);

-- Analytics table
CREATE TABLE IF NOT EXISTS analytics (
  id TEXT PRIMARY KEY,
  card_id TEXT NOT NULL,
  col_id TEXT NOT NULL,
  time_spent_ms INTEGER,
  moved_at DATETIME,
  FOREIGN KEY (card_id) REFERENCES cards(id),
  FOREIGN KEY (col_id) REFERENCES columns(id)
);

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_cards_col_id ON cards(col_id);
CREATE INDEX IF NOT EXISTS idx_cards_user_id ON cards(user_id);
CREATE INDEX IF NOT EXISTS idx_cards_brand_id ON cards(brand_id);
CREATE INDEX IF NOT EXISTS idx_card_history_card_id ON card_history(card_id);
CREATE INDEX IF NOT EXISTS idx_card_history_user_id ON card_history(user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON notifications(user_id);
CREATE INDEX IF NOT EXISTS idx_analytics_card_id ON analytics(card_id);
