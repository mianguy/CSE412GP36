from agent.llm_agent import generate_sql
from agent.tools import validate_sql

questions = [
    "How many components are there?",
    "Show all components",
    "How many experiments are there?",
    "Show all variables",
    "Show the average observation value",
    "Show each component and its variables"
]

# Test SQL generation
for question in questions:
    print("\nQuestion:", question)

    try:
        sql = generate_sql(question)
        print("SQL:", sql)
        print("Valid SQL:", validate_sql(sql))
    except Exception as e:
        print("Error:", e)

# Test SQL safety
print("\nSQL Safety Tests")

assert validate_sql("SELECT * FROM component")
assert not validate_sql("DROP TABLE component")
assert not validate_sql("DELETE FROM component")
assert not validate_sql("UPDATE component SET name = 'test'")
assert not validate_sql("SELECT * FROM employee")

print("All SQL safety tests passed.")