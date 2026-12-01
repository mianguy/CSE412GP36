-- CSE 412 Group 36
-- Part 3: SQL Queries
-- Aung Ko Ko

-- Q1: Add a demonstration manufacturing parameter.
-- This example uses an ID and name reserved for this demo.
BEGIN;

INSERT INTO variable
    (variable_id, name, role, step_no, nominal_value)
VALUES
    (-900001, 'demo_processing_time_ak', 'parameter', 1, 10.5)
RETURNING *;

-- Q2: Update the demonstration parameter.
UPDATE variable
SET nominal_value = 12.5
WHERE variable_id = -900001
  AND name = 'demo_processing_time_ak'
RETURNING *;

-- Q3: Delete the demonstration parameter.
DELETE FROM variable
WHERE variable_id = -900001
  AND name = 'demo_processing_time_ak'
RETURNING *;

-- Finish the demonstration without keeping changes.
ROLLBACK;

-- Q4: List simulation files and their experiments and components.
SELECT
    e.code AS experiment_code,
    c.name AS component_name,
    c.kind,
    c.part,
    d.filename,
    d.num_rows
FROM dataset_file AS d
JOIN experiment AS e
    ON d.experiment_id = e.experiment_id
JOIN component AS c
    ON d.component_id = c.component_id
ORDER BY e.code, c.name, d.filename;

-- Q5: Summarize recorded measurements for each experiment,
-- component, and variable.
SELECT
    e.code AS experiment_code,
    c.name AS component_name,
    v.name AS variable_name,
    COUNT(*) AS measurement_count,
    MIN(o.value) AS minimum_value,
    MAX(o.value) AS maximum_value,
    ROUND(AVG(o.value), 2) AS average_value
FROM observation AS o
JOIN dataset_file AS d
    ON o.file_id = d.file_id
JOIN experiment AS e
    ON d.experiment_id = e.experiment_id
JOIN component AS c
    ON d.component_id = c.component_id
JOIN variable AS v
    ON o.variable_id = v.variable_id
GROUP BY
    e.experiment_id, e.code,
    c.component_id, c.name,
    v.variable_id, v.name
ORDER BY e.code, c.name, v.name;
