"""
db_connection.py — PostgreSQL connection for the backend.

Loads database settings from backend/.env and provides helper functions so
the rest of the backend (app.py) can run queries without repeating connection
code. Both read-only SELECTs and parameterized writes go through run_query().

Author: Mia Nguyen
"""

import os
import psycopg2
import psycopg2.extras
from dotenv import load_dotenv

# Load the variables from backend/.env into the environment.
load_dotenv()

# Database settings, read from .env.
_raw_settings = {
    "dbname": os.getenv("DB_NAME", "chip_sim"),
    "user": os.getenv("DB_USER", ""),
    "password": os.getenv("DB_PASSWORD", ""),
    "host": os.getenv("DB_HOST", ""),
    "port": os.getenv("DB_PORT", ""),
}
# Drop blank values so psycopg2 uses its defaults. A blank host makes it
# connect through the local Unix socket — the same way `psql chip_sim`
# connects, which is what works on this machine.
DB_SETTINGS = {k: v for k, v in _raw_settings.items() if v}


def get_connection():
    """Open and return a new PostgreSQL connection using the .env settings."""
    return psycopg2.connect(**DB_SETTINGS)


def run_query(sql, params=None, fetch=True):
    """
    Run a SQL statement safely and return the result.

    sql    : SQL string, using %s placeholders for any values.
    params : tuple/list of values for the placeholders. Using placeholders
             instead of putting values directly in the SQL is what protects
             against SQL injection.
    fetch  : True  -> SELECT: returns a list of dict rows (easy to send as JSON).
             False -> INSERT/UPDATE/DELETE: commits and returns rows affected.
    """
    conn = get_connection()
    try:
        # RealDictCursor returns each row as a dict like {"column": value}.
        cur = conn.cursor(cursor_factory=psycopg2.extras.RealDictCursor)
        cur.execute(sql, params or ())

        if fetch:
            result = [dict(r) for r in cur.fetchall()]
        else:
            conn.commit()
            result = cur.rowcount  # number of rows changed

        cur.close()
        return result
    finally:
        conn.close()


# Self-test: run `python backend/db_connection.py` to check the connection.
if __name__ == "__main__":
    try:
        rows = run_query("SELECT COUNT(*) AS n FROM variable;")
        print("Connection OK. variable table has", rows[0]["n"], "rows.")
    except Exception as e:
        print("Connection failed:", e)