# Group 36 — Frontend handoff
Frontend only: HTML, CSS, JavaScript; no dependencies. Open index.html in Chrome (or run `python3 -m http.server 8000` in this folder and visit http://localhost:8000).

Default is clearly labeled local preview using Phase 2 report counts and sample records. Parameter edits persist for the browser session only. IDs in the preview are illustrative. Analytics preview includes three report examples, not all 108 groups. Dashboard counts are the report baseline, not live counts. Screenshots are preview evidence only; replace them with live screenshots after integration.

## Backend integration
Serve these three frontend files from the backend's static directory and change `API_BASE` in app.js to `/api`. The following is a proposed contract; coordinate route names with the backend teammate. All GET responses are JSON arrays except overview. Use actual PostgreSQL queries, parameterized writes, transaction commits, and return constraint errors as JSON `{ "error": "message" }` with an appropriate HTTP status. Do not put database credentials in JavaScript.

- GET /api/overview: object with experiments, components, variables, dataset_files, observations, component_variables (integer counts) and by_experiment (array of experiment_code, observation_count).
- GET /api/variables: array of variable_id, name, role, step_no, nominal_value.
- POST /api/variables: accepts the same fields; inserts parameter. Return JSON or 204.
- PUT /api/variables/:id: accepts the same fields; updates parameter by ID. Return JSON or 204.
- DELETE /api/variables/:id: deletes parameter by ID, respecting foreign keys. Return JSON or 204.
- GET /api/datasets: array of experiment_code, component_name, kind, part, filename, num_rows (Phase 2 query 4).
- GET /api/summaries: array of experiment_code, component_name, variable_name, measurement_count, minimum_value, maximum_value, average_value (Phase 2 query 5).

Verify against exact schema.sql and Phase 1 requirements, which were not supplied. Test CRUD with a new unused ID, then remove that test record. Verify dataset results (36) and summary results (108) against original loaded database. Capture fresh screenshots for the final user manual after live connection.
