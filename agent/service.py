from agent.llm_agent import generate_sql
from agent.database import execute_sql


def ask_question(question):
    """Convert a user question into SQL and return database results."""

    sql = generate_sql(question)
    result = execute_sql(sql)

    return {
        "question": question,
        "sql": sql,
        "columns": result["columns"],
        "rows": result["rows"],
        "truncated": result["truncated"]
    }


if __name__ == "__main__":
    question = "How many components are there?"
    result = ask_question(question)

    print("Question:", result["question"])
    print("Generated SQL:", result["sql"])
    print("Columns:", result["columns"])
    print("Results:", result["rows"])