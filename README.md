# CSE 412 Group 36 — Intel Chip Manufacturing Simulation Database

A database application over Intel chip-manufacturing simulation data (DEVS). Users explore the simulation through a web dashboard and an LLM agent that answers natural-language questions, all backed by PostgreSQL.

## Demo Video
(https://youtu.be/sAKBlYHViok)

## What it does
Users can browse simulation experiments, components, variables, dataset files, and measurement observations through a dashboard, and ask natural-language questions through an LLM agent that translates them into SQL. PostgreSQL is the system of record; the app is the interface.

## Tech Stack
- PostgreSQL (database)
- Python / Flask (backend API)
- Gemini API (LLM agent)
- HTML, CSS, JavaScript (frontend)

## Running the Application

### Prerequisites
- PostgreSQL installed and running
- Python 3

### 1. Set up the database
Create the database and load the dump (schema + data in one file):
```
createdb chip_sim
psql chip_sim -f database/db_dump.sql
```

### 2. Set up the backend
From the project root:
```
python3 -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r backend/requirements.txt
pip install -r agent/requirements.txt
```

### 3. Configure the database connection
Create a file named `.env` inside the `backend/` folder:
```
DB_NAME=chip_sim
DB_USER=your_postgres_username
DB_PASSWORD=your_password_if_any
DB_HOST=
DB_PORT=5432
```
Leave `DB_HOST` blank to use the local socket. Set `DB_PORT` to the port your PostgreSQL runs on (commonly 5432).

### 4. Run the app
```
python backend/app.py
```
Then open http://localhost:8000 in your browser.
For AI Assistant setup (Gemini API key and the read-only `chip_agent` account), see `docs/user_manual.md`.

## Troubleshooting

**"database chip_sim does not exist" or connection errors**
Your `.env` settings must match your local PostgreSQL. Check:
- `DB_USER` — your PostgreSQL username. On Mac/Homebrew this is usually your computer username; find it by running `whoami`.
- `DB_PORT` — the port your PostgreSQL runs on. Find it with:
  ```
  psql -c "SHOW port;"
  ```
  Put that number in `DB_PORT` (it's commonly 5432).
- `DB_HOST` — leave blank to use the local socket (recommended).

**"psql: command not found"**
PostgreSQL isn't installed or isn't on your PATH. Install PostgreSQL first, then make sure it's running.

**Port 8000 already in use**
Something else is using port 8000. Either stop it, or change the port on the last line of `backend/app.py` (`app.run(debug=True, port=8000)`) to another number like 8001, and visit that port instead.

**The dashboard loads but shows no data / says "LOCAL PREVIEW"**
Make sure you loaded the database dump (Step 1) and that the backend server is running (`python backend/app.py`). The page must be opened through the backend at http://localhost:8000, not by double-clicking index.html.

## Project Structure
- `backend/` — Flask API and database connection
- `frontend/` — dashboard (HTML, CSS, JavaScript)
- `agent/` — LLM agent
- `database/` — schema, data, example queries, and database dump
- `docs/` — user manual and final report

## Team
- **Mia** — backend, database connection, SQL operations, database dump, GitHub repository
- **Jackson** — frontend development, interface design, screenshots
- **Aung Ko Ko** — LLM agent integration, user manual, final report, demo video
