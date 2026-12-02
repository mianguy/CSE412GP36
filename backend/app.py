"""
app.py — Flask backend for the Group 36 manufacturing simulation app.

Serves the frontend files and provides the JSON API endpoints the frontend
calls. All database access goes through run_query() in db_connection.py, using
parameterized SQL so user input can never be injected.

Endpoints (see frontend README for the contract):
  GET    /api/overview          dashboard counts + observations per experiment
  GET    /api/variables         list all variables
  POST   /api/variables         add a parameter
  PUT    /api/variables/<id>    update a parameter
  DELETE /api/variables/<id>    delete a parameter
  GET    /api/datasets          dataset-file metadata (Phase 2 query 4)
  GET    /api/summaries         grouped measurement stats (Phase 2 query 5)

Author: Mia Nguyen
"""

import os
from flask import Flask, jsonify, request, send_from_directory
from flask_cors import CORS
from db_connection import run_query

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from agent.service import ask_question

# Folder that holds the frontend files (index.html, app.js, style.css).
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
FRONTEND_DIR = os.path.join(BASE_DIR, "..", "frontend")

app = Flask(__name__, static_folder=FRONTEND_DIR, static_url_path="")
CORS(app)  # allow the browser to call the API during local testing

# Serve the frontend
@app.route("/")
def index():
    """Serve the main page."""
    return send_from_directory(FRONTEND_DIR, "index.html")


# API endpoints
@app.route("/api/overview")
def overview():
    """Dashboard counts plus observation count per experiment."""
    counts = run_query("""
        SELECT
            (SELECT COUNT(*) FROM experiment)         AS experiments,
            (SELECT COUNT(*) FROM component)          AS components,
            (SELECT COUNT(*) FROM variable)           AS variables,
            (SELECT COUNT(*) FROM dataset_file)       AS dataset_files,
            (SELECT COUNT(*) FROM observation)        AS observations,
            (SELECT COUNT(*) FROM component_variable) AS component_variables;
    """)[0]

    by_experiment = run_query("""
        SELECT e.code AS experiment_code, COUNT(o.obs_id) AS observation_count
        FROM experiment e
        JOIN dataset_file f ON f.experiment_id = e.experiment_id
        JOIN observation o  ON o.file_id = f.file_id
        GROUP BY e.code
        ORDER BY e.code;
    """)

    result = dict(counts)
    result["by_experiment"] = by_experiment
    return jsonify(result)


@app.route("/api/variables")
def get_variables():
    """Return every variable."""
    rows = run_query("""
        SELECT variable_id, name, role, step_no, nominal_value::float AS nominal_value
        FROM variable
        ORDER BY variable_id;
    """)
    return jsonify(rows)


@app.route("/api/variables", methods=["POST"])
def add_variable():
    """Insert a new parameter."""
    data = request.get_json()
    try:
        run_query(
            """INSERT INTO variable (variable_id, name, role, step_no, nominal_value)
               VALUES (%s, %s, %s, %s, %s);""",
            (data["variable_id"], data["name"], data.get("role", "parameter"),
             data.get("step_no"), data.get("nominal_value")),
            fetch=False,
        )
        return ("", 204)
    except Exception as e:
        return jsonify({"error": str(e)}), 400


@app.route("/api/variables/<int:variable_id>", methods=["PUT"])
def update_variable(variable_id):
    """Update an existing parameter by ID."""
    data = request.get_json()
    try:
        affected = run_query(
            """UPDATE variable
               SET name = %s, role = %s, step_no = %s, nominal_value = %s
               WHERE variable_id = %s;""",
            (data["name"], data.get("role", "parameter"),
             data.get("step_no"), data.get("nominal_value"), variable_id),
            fetch=False,
        )
        if affected == 0:
            return jsonify({"error": "Variable not found"}), 404
        return ("", 204)
    except Exception as e:
        return jsonify({"error": str(e)}), 400


@app.route("/api/variables/<int:variable_id>", methods=["DELETE"])
def delete_variable(variable_id):
    """Delete a parameter by ID (fails cleanly if it's still referenced)."""
    try:
        affected = run_query(
            "DELETE FROM variable WHERE variable_id = %s;",
            (variable_id,),
            fetch=False,
        )
        if affected == 0:
            return jsonify({"error": "Variable not found"}), 404
        return ("", 204)
    except Exception as e:
        return jsonify({"error": str(e)}), 400


@app.route("/api/datasets")
def get_datasets():
    """Dataset-file metadata joined with experiment and component (Phase 2 query 4)."""
    rows = run_query("""
        SELECT e.code AS experiment_code,
               c.name AS component_name,
               c.kind,
               c.part,
               f.filename,
               f.num_rows
        FROM dataset_file f
        JOIN experiment e ON e.experiment_id = f.experiment_id
        JOIN component  c ON c.component_id  = f.component_id
        ORDER BY e.code, c.name;
    """)
    return jsonify(rows)


@app.route("/api/summaries")
def get_summaries():
    """Grouped measurement stats per experiment/component/variable (Phase 2 query 5)."""
    rows = run_query("""
        SELECT e.code AS experiment_code,
               c.name AS component_name,
               v.name AS variable_name,
               COUNT(o.obs_id)               AS measurement_count,
               MIN(o.value)::float           AS minimum_value,
               MAX(o.value)::float           AS maximum_value,
               ROUND(AVG(o.value), 2)::float AS average_value
        FROM observation o
        JOIN dataset_file f ON f.file_id = o.file_id
        JOIN experiment  e ON e.experiment_id = f.experiment_id
        JOIN component   c ON c.component_id  = f.component_id
        JOIN variable    v ON v.variable_id   = o.variable_id
        GROUP BY e.code, c.name, v.name
        ORDER BY e.code, c.name, v.name;
    """)
    return jsonify(rows)

# LLM Agent API
@app.route("/api/ask", methods=["POST"])
def ask_agent():
    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return jsonify({"error": "Invalid request."}), 400

    question = data.get("question", "")

    if not isinstance(question, str) or not question.strip():
        return jsonify({"error": "Please enter a question."}), 400

    if len(question) > 1000:
        return jsonify({"error": "Question is too long."}), 400

    try:
        result = ask_question(question)
        return jsonify(result)

    except ValueError:
        return jsonify({
            "error": "This question is not supported."
        }), 400

    except Exception:
        app.logger.exception("Agent request failed")
        return jsonify({
            "error": "Unable to process the question."
        }), 500

if __name__ == "__main__":
    # Once running, visit http://localhost:8000 in your browser.
    app.run(debug=True, port=8000)