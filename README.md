# CSE 412 Group 36 — Intel Chip Manufacturing Simulation Database

A database application over Intel chip-manufacturing simulation data (DEVS). Users explore the simulation through a web dashboard and an LLM agent that answers natural-language questions, all backed by PostgreSQL.

## Demo Video
[YouTube link here]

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