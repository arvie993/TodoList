-- Daily items table
CREATE TABLE IF NOT EXISTS items (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  created_date DATE
);

-- Seed data (optional)
INSERT INTO items (title, created_date)
VALUES ('Buy milk', CURRENT_DATE), ('Finish homework', CURRENT_DATE)
ON CONFLICT DO NOTHING;

-- Weekly items table
CREATE TABLE IF NOT EXISTS weekly_items (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  day_of_week SMALLINT NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
  created_date DATE
);