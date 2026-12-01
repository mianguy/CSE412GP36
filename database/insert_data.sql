-- CSE 412 Group 36 | Midterm Part 2: Synthetic Data Loading
-- Designed for the exact schema.sql supplied by the group.
-- All values are synthetic demonstration data, NOT actual Intel production data.
-- Run schema.sql ONCE before this script. Do not rerun schema.sql afterward:
-- its DROP TABLE statements delete these records.
-- This script is intended for a fresh, empty database and runs in one transaction.
BEGIN;

-- 1. Independent entities
INSERT INTO variable (variable_id, name, role, step_no, nominal_value) VALUES
(1, 'processingTime1', 'parameter', 1, 12.5),
(2, 'processingTime2', 'parameter', 2, 14.0),
(3, 'processingTime3', 'parameter', 3, 18.5),
(4, 'processingTime4', 'parameter', 4, 21.0),
(5, 'processingTime5', 'parameter', 5, 16.0),
(6, 'processingTime6', 'parameter', 6, 19.0),
(7, 'ThruputA', 'metric', NULL, NULL),
(8, 'ThruputB', 'metric', NULL, NULL),
(9, 'q_step1', 'state', 1, 0),
(10, 'q_step2', 'state', 2, 0),
(11, 'q_step3', 'state', 3, 0),
(12, 'q_step4', 'state', 4, 0),
(13, 'q_step5', 'state', 5, 0),
(14, 'q_step6', 'state', 6, 0),
(15, 'inputWafers', 'input_port', NULL, NULL),
(16, 'outputWafers', 'output_port', NULL, NULL);

INSERT INTO component (component_id, name, kind, stage_no, part) VALUES
(1, 'a1', 'Machine', 1, 'Diffusion'),
(2, 'a2', 'Machine', 2, 'Diffusion'),
(3, 'b1', 'Machine', 1, 'Implantation'),
(4, 'b2', 'Machine', 2, 'Implantation'),
(5, 'c1', 'Machine', 1, 'Lithography'),
(6, 'c2', 'Machine', 2, 'Lithography'),
(7, 'cd1', 'Coordinator', 1, 'Diffusion'),
(8, 'trl1', 'Transducer', 2, 'Lithography'),
(9, 'gen1', 'Generator', 1, 'Implantation');

INSERT INTO experiment (experiment_id, code, num_pa, num_pb, num_tv, num_sim_steps) VALUES
(1, '0-6-0-235', 0, 6, 0, 235),
(2, '2-4-1-235', 2, 4, 1, 235),
(3, '3-3-2-300', 3, 3, 2, 300),
(4, '4-2-1-400', 4, 2, 1, 400);

-- 2. Junction table (three variables associated with each component)
INSERT INTO component_variable (component_id, variable_id, column_position) VALUES
(1, 1, 1), (1, 9, 2), (1, 16, 3),
(2, 2, 1), (2, 10, 2), (2, 16, 3),
(3, 3, 1), (3, 11, 2), (3, 16, 3),
(4, 4, 1), (4, 12, 2), (4, 16, 3),
(5, 5, 1), (5, 13, 2), (5, 16, 3),
(6, 6, 1), (6, 14, 2), (6, 16, 3),
(7, 9, 1), (7, 10, 2), (7, 15, 3),
(8, 7, 1), (8, 8, 2), (8, 16, 3),
(9, 15, 1), (9, 7, 2), (9, 8, 3);

-- 3. One synthetic CSV-file metadata record per experiment/component pair.
-- Each synthetic file represents 12 rows (12 time points).
INSERT INTO dataset_file (file_id, experiment_id, component_id, filename, num_rows)
SELECT
  (e.experiment_id - 1) * 9 + c.component_id AS file_id,
  e.experiment_id,
  c.component_id,
  'synthetic_exp' || e.experiment_id || '_' || c.name || '.csv' AS filename,
  12 AS num_rows
FROM experiment e
CROSS JOIN component c;

-- 4. Observation measurements: 36 files x 12 times x 3 variables = 1,296.
-- Deterministic test-value formula (illustrative, not scientific simulation output).
-- For each file, each of its 3 associated variables is observed at t=0..11.
INSERT INTO observation (obs_id, file_id, variable_id, sim_time, value, fill_method)
SELECT
  ((d.file_id - 1) * 36 + (t.step * 3) + cv.column_position)::BIGINT AS obs_id,
  d.file_id,
  cv.variable_id,
  t.step::NUMERIC AS sim_time,
  CASE
    WHEN v.role = 'parameter' THEN v.nominal_value + (d.experiment_id - 1) * 0.25
    WHEN v.role = 'state' THEN ((d.file_id + t.step + cv.column_position) % 8)::NUMERIC
    WHEN v.role = 'metric' THEN (10 + 2 * t.step + d.experiment_id + cv.column_position)::NUMERIC
    ELSE ((2 * t.step + d.component_id + cv.column_position) % 15)::NUMERIC
  END AS value,
  'none' AS fill_method
FROM dataset_file d
JOIN component_variable cv ON cv.component_id = d.component_id
JOIN variable v ON v.variable_id = cv.variable_id
CROSS JOIN generate_series(0, 11) AS t(step);

COMMIT;

-- Demonstration: table row counts, expected 16, 9, 4, 27, 36, 1296.
SELECT 'variable' AS table_name, COUNT(*) AS row_count FROM variable
UNION ALL SELECT 'component', COUNT(*) FROM component
UNION ALL SELECT 'experiment', COUNT(*) FROM experiment
UNION ALL SELECT 'component_variable', COUNT(*) FROM component_variable
UNION ALL SELECT 'dataset_file', COUNT(*) FROM dataset_file
UNION ALL SELECT 'observation', COUNT(*) FROM observation;

-- Examples to show during the PostgreSQL demonstration:
SELECT * FROM variable LIMIT 10;
SELECT * FROM component;
SELECT * FROM experiment;
SELECT * FROM component_variable LIMIT 10;
SELECT * FROM dataset_file LIMIT 10;
SELECT * FROM observation LIMIT 10;

-- Integrity sanity check: the following should return 0 rows.
SELECT o.obs_id
FROM observation o
JOIN dataset_file d ON d.file_id = o.file_id
LEFT JOIN component_variable cv
  ON cv.component_id = d.component_id AND cv.variable_id = o.variable_id
WHERE cv.variable_id IS NULL;
