# Permalist — Todo List (Daily + Weekly)

A simple Node.js + Express + EJS app backed by PostgreSQL. It lets you manage a daily todo list (Today) and a weekly board (Mon–Sun) with add, edit, and delete actions.

## Features

- Daily list at `/` with add/edit/delete
- Weekly board at `/weekly` with per‑day columns (Mon–Sun)
- Created date shown next to items
- EJS views with shared header/footer partials
- Minimal CSS and icons served from `public/`

## Tech stack

- Node.js (ES modules)
- Express
- EJS templates
- PostgreSQL (`pg`)
- body-parser
- dotenv (for environment variables)

## Prerequisites

- Node.js 18+ (LTS recommended)
- PostgreSQL 13+ running locally or remotely
- A database and a user with privileges to create tables and insert/update/delete rows

## Quick start

1) Install dependencies

```powershell
npm install
```

2) Configure environment

Create a `.env` file in the project root (there is one in the repo path; update the values to match your setup):

```dotenv
DB_USER=your_db_user
DB_PASSWORD=your_db_password
DB_HOST=localhost
DB_NAME=your_database_name
DB_PORT=5432
```

3) Set up the database schema

The app expects the following tables and columns. You can run this script in your database:

```sql
-- Daily items
CREATE TABLE IF NOT EXISTS items (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  created_date DATE
);

-- Seed example data (optional)
INSERT INTO items (title, created_date) VALUES
  ('Buy milk', CURRENT_DATE),
  ('Finish homework', CURRENT_DATE);

-- Weekly items
CREATE TABLE IF NOT EXISTS weekly_items (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  day_of_week SMALLINT NOT NULL CHECK (day_of_week BETWEEN 1 AND 7),
  created_date DATE
);
```

Notes:
- The repository includes `queries.sql`, which creates an `items` table without `created_date`. The application code uses `created_date`, so prefer the schema above.
- The weekly board also uses `created_date` and a `day_of_week` value from 1 (Monday) to 7 (Sunday).

4) Run the server

```powershell
npm start
# or start in watch mode (auto-restart on changes)
npm run dev
```

Open http://localhost:3000 for Today, and http://localhost:3000/weekly for the weekly board.

## Scripts

- `npm start` — starts the Express server on port 3000
- `npm run dev` — starts the server with nodemon (watch mode)
- `npm test` — placeholder

## Environment variables

- `DB_USER` — PostgreSQL username
- `DB_PASSWORD` — PostgreSQL password
- `DB_HOST` — Hostname (e.g., `localhost`)
- `DB_NAME` — Database name
- `DB_PORT` — Port (defaults to 5432 if not set)

## Endpoints (HTML forms)

- GET `/` — render daily list
- POST `/add` — add daily item (`newItem`)
- POST `/edit` — edit daily item (`updatedItemId`, `updatedItemTitle`)
- POST `/delete` — delete daily item (`deleteItemId`)
- GET `/weekly` — render weekly board
- POST `/weekly/add` — add weekly item (`newItem`, `day` 1–7)
- POST `/weekly/edit` — edit weekly item (`updatedItemId`, `updatedItemTitle`)
- POST `/weekly/delete` — delete weekly item (`deleteItemId`)

## Project structure

```
index.js               # Express server and routes (daily + weekly)
package.json           # Scripts and dependencies
queries.sql            # Baseline schema (see README for current schema)
solution.js            # Extra script (not used by server)
public/
  assets/
    icons/             # UI icons
  styles/
    demo.css           # Main demo styles
    main.css           # Additional styles
views/
  index.ejs            # Daily list view
  weekly.ejs           # Weekly board view
  partials/
    header.ejs         # Shared header + navigation
    footer.ejs         # Shared footer
```

## Troubleshooting

- "Cannot find module 'dotenv/config'":
  - Run `npm install dotenv --save`, then start again.
- Database connection errors:
  - Confirm `.env` values and that PostgreSQL is reachable.
  - Ensure the tables match the schema in this README.
- Port already in use:
  - The server listens on port 3000 (hardcoded). Stop the other process or change `port` in `index.js`.

## License

ISC
