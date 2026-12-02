import os
from pathlib import Path
from dotenv import load_dotenv
from google import genai
from google.genai import types

from agent.prompts import SYSTEM_PROMPT
from agent.tools import validate_sql

# Load the Gemini API key
load_dotenv(Path(__file__).parent / ".env")


def generate_sql(question):
    # Check the user's question
    if not question or not question.strip():
        raise ValueError("Please enter a question.")

    # Get the API key
    api_key = os.getenv("GEMINI_API_KEY")

    if not api_key:
        raise ValueError("Gemini API key is missing.")

    # Connect to Gemini
    client = genai.Client(api_key=api_key)

    # Generate a SQL query
    response = client.models.generate_content(
        model=os.getenv("GEMINI_MODEL", "gemini-3.5-flash-lite"),
        contents=question,
        config=types.GenerateContentConfig(
            system_instruction=SYSTEM_PROMPT,
            temperature=0
        )
    )

    # Get the generated SQL
    sql = (response.text or "").strip()

    # Check unsupported questions
    if sql.upper() == "UNSUPPORTED":
        raise ValueError("This question is not supported.")

    # Validate the generated SQL
    if not validate_sql(sql):
        raise ValueError("Generated SQL is not allowed.")

    return sql