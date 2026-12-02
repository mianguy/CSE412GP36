import os
from pathlib import Path

import psycopg2
from dotenv import load_dotenv
from agent.tools import validate_sql

load_dotenv(Path(__file__).parent / ".env")


def get_connection():
    """Connect using the read-only agent account."""

    return psycopg2.connect(
        dbname=os.getenv("AGENT_DB_NAME"),
        user=os.getenv("AGENT_DB_USER"),
        password=os.getenv("AGENT_DB_PASSWORD"),
        host=os.getenv("AGENT_DB_HOST"),
        port=os.getenv("AGENT_DB_PORT"),
        connect_timeout=5
    )


def execute_sql(sql):
    """Validate and execute a read-only SQL query."""

    if not validate_sql(sql):
        raise ValueError("SQL query is not allowed.")

    conn = get_connection()

    try:
        conn.set_session(readonly=True)

        with conn.cursor() as cur:
            cur.execute("SET LOCAL statement_timeout = '5s'")
            cur.execute("SET LOCAL search_path = pg_catalog, public")

            cur.execute(sql)

            columns = [col.name for col in cur.description]
            rows = cur.fetchmany(101)

            return {
                "columns": columns,
                "rows": [list(row) for row in rows[:100]],
                "truncated": len(rows) > 100
            }

    finally:
        conn.close()


if __name__ == "__main__":
    result = execute_sql(
        "SELECT COUNT(*) AS total FROM component;"
    )

    print("Agent database connection successful.")
    print(result)