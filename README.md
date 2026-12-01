# CSE 412 Group 36 — Intel Chip Manufacturing Simulation Database
An LLM agent that lets users ask plain English questions about Intel
chip manufacturing simulation data, backed by a PostgreSQL database.

## Demo Video
[YouTube link here]

## What it does
Users type natural language questions (example: "Which components have the
highest average processing time?"). The LLM agent translates the
question into SQL, runs it against PostgreSQL, and explains the result.

## Tech Stack
- PostgreSQL (database)
- Python (backend + agent)
- [Gemini / OpenAI] API (LLM)
- Streamlit (interface)

## Setup
1. Create the database:
2. Install Python packages:
3. Add your LLM API key (see below)
4. Run the app:

## Database
- `schema.sql` — table definitions (Phase 1)
- `insert_data.sql` — synthetic data (Phase 2)
- `db_dump.sql` — full dump to recreate the database

## Team
- Mia — backend, database connection, SQL operations, DB dump, repo
- Jackson — frontend, interface design
- Aung Ko Ko — LLM agent integration, user manual, report, video
