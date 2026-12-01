-- =====================================================================
-- CSE 412 Group 36 — Intel Chip Manufacturing Simulation Database
-- Midterm Phase, Part 1: ER-to-Relational (DDL)
-- Author: Mia Nguyen
-- Source: Phase 1 ER diagram
--   Entities: Experiment, Component, Variable,
--             Component_Variable, Dataset_File, Observation
--
-- NOTE ON RUN ORDER: tables with no foreign keys are created first,
-- then the tables that reference them. The DROP block lets you re-run
-- the whole script cleanly while you're still building.
-- =====================================================================


-- ---------------------------------------------------------------------
-- RESET (optional): drop existing tables so the script can be re-run
-- from scratch. Dropped in REVERSE dependency order.
-- >>> Comment this block out once real data is loaded, or you'll wipe it.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS observation         CASCADE;
DROP TABLE IF EXISTS dataset_file        CASCADE;
DROP TABLE IF EXISTS component_variable  CASCADE;
DROP TABLE IF EXISTS experiment          CASCADE;
DROP TABLE IF EXISTS component           CASCADE;
DROP TABLE IF EXISTS variable            CASCADE;


-- ---------------------------------------------------------------------
-- 1. VARIABLE
-- A measured quantity a component can expose (e.g. processingTime3,
-- ThruputA, q_step2). Standalone entity — no foreign keys.
-- ---------------------------------------------------------------------
CREATE TABLE variable (
    variable_id   INTEGER  PRIMARY KEY,         -- unique id for each variable
    name          TEXT     NOT NULL UNIQUE,     -- variable name; unique (UK in diagram)
    role          TEXT     NOT NULL,            -- what the variable represents (see CHECK)
    step_no       INTEGER,                      -- manufacturing step 1..6; NULL if not step-specific
    nominal_value NUMERIC,                      -- default/parameter value (Table 2); NULL if N/A

    -- role is limited to the values listed in the ER diagram
    CONSTRAINT chk_variable_role
        CHECK (role IN ('input_port','output_port','state','parameter','metric')),
    -- step_no, when present, must be between 1 and 6
    CONSTRAINT chk_variable_step_no
        CHECK (step_no IS NULL OR step_no BETWEEN 1 AND 6)
);


-- ---------------------------------------------------------------------
-- 2. COMPONENT
-- A part of the DEVS simulation (e.g. a1, cd2, trl1). Standalone entity.
-- ---------------------------------------------------------------------
CREATE TABLE component (
    component_id INTEGER PRIMARY KEY,           -- unique id for each component
    name         TEXT    NOT NULL UNIQUE,       -- component name; unique (UK)
    kind         TEXT    NOT NULL,              -- type of component (see CHECK)
    stage_no     INTEGER NOT NULL,              -- pipeline stage: 1 or 2
    part         TEXT    NOT NULL,              -- manufacturing part/area (see CHECK)

    CONSTRAINT chk_component_kind
        CHECK (kind IN ('Machine','Coordinator','Transducer','Generator')),
    CONSTRAINT chk_component_stage_no
        CHECK (stage_no IN (1,2)),
    CONSTRAINT chk_component_part
        CHECK (part IN ('Diffusion','Implantation','Lithography'))
);


-- ---------------------------------------------------------------------
-- 3. EXPERIMENT
-- One simulation run/configuration, identified by a config code
-- (e.g. '0-6-0-235'). Standalone entity.
-- ---------------------------------------------------------------------
CREATE TABLE experiment (
    experiment_id INTEGER PRIMARY KEY,          -- unique id for each run
    code          TEXT    NOT NULL UNIQUE,      -- config code like '0-6-0-235' (UK)
    num_pa        INTEGER NOT NULL,             -- config parameter: count of PA
    num_pb        INTEGER NOT NULL,             -- config parameter: count of PB
    num_tv        INTEGER NOT NULL,             -- config parameter: count of TV
    num_sim_steps INTEGER NOT NULL              -- number of simulation steps in the run
);


-- ---------------------------------------------------------------------
-- 4. COMPONENT_VARIABLE  (junction / bridge table)
-- Resolves the many-to-many between COMPONENT and VARIABLE: which
-- variables each component exposes, plus their column order in the CSV.
-- Composite primary key (component_id, variable_id).
-- ---------------------------------------------------------------------
CREATE TABLE component_variable (
    component_id    INTEGER NOT NULL,           -- FK -> component
    variable_id     INTEGER NOT NULL,           -- FK -> variable
    column_position INTEGER NOT NULL,           -- order this variable appears in the source CSV

    PRIMARY KEY (component_id, variable_id),    -- each component exposes a given variable at most once
    CONSTRAINT fk_cv_component
        FOREIGN KEY (component_id) REFERENCES component (component_id),
    CONSTRAINT fk_cv_variable
        FOREIGN KEY (variable_id)  REFERENCES variable  (variable_id)
);


-- ---------------------------------------------------------------------
-- 5. DATASET_FILE
-- A CSV output file produced by an experiment for a component.
-- References EXPERIMENT ("produces") and COMPONENT ("measured in").
-- ---------------------------------------------------------------------
CREATE TABLE dataset_file (
    file_id       INTEGER PRIMARY KEY,          -- unique id for each file
    experiment_id INTEGER NOT NULL,             -- FK -> experiment that produced the file
    component_id  INTEGER NOT NULL,             -- FK -> component the file measures
    filename      TEXT    NOT NULL UNIQUE,      -- file name; unique (UK)
    num_rows      INTEGER NOT NULL,             -- number of data rows in the file

    CONSTRAINT fk_file_experiment
        FOREIGN KEY (experiment_id) REFERENCES experiment (experiment_id),
    CONSTRAINT fk_file_component
        FOREIGN KEY (component_id)  REFERENCES component  (component_id)
);


-- ---------------------------------------------------------------------
-- 6. OBSERVATION
-- The core fact table: one variable's value at one simulation time,
-- inside one dataset file. Largest table, so it uses a BIGINT key.
-- References DATASET_FILE ("records") and VARIABLE ("instantiated in").
-- ---------------------------------------------------------------------
CREATE TABLE observation (
    obs_id      BIGINT  PRIMARY KEY,            -- unique id for each measurement
    file_id     INTEGER NOT NULL,               -- FK -> dataset_file this row came from
    variable_id INTEGER NOT NULL,               -- FK -> variable being measured
    sim_time    NUMERIC NOT NULL,               -- real-valued DEVS simulation time
    value       NUMERIC NOT NULL,               -- the measured value
    fill_method TEXT    NOT NULL,               -- how the value was obtained/filled (see CHECK)

    CONSTRAINT fk_obs_file
        FOREIGN KEY (file_id)     REFERENCES dataset_file (file_id),
    CONSTRAINT fk_obs_variable
        FOREIGN KEY (variable_id) REFERENCES variable     (variable_id),
    CONSTRAINT chk_obs_fill_method
        CHECK (fill_method IN ('none','forward','backward'))
);


-- ---------------------------------------------------------------------
-- OPTIONAL: indexes to speed up the SELECT queries in Part 3.
-- The observation table will be huge, so these help a lot. Safe to add.
-- ---------------------------------------------------------------------
CREATE INDEX idx_obs_file        ON observation (file_id);
CREATE INDEX idx_obs_variable    ON observation (variable_id);
CREATE INDEX idx_obs_sim_time    ON observation (sim_time);
CREATE INDEX idx_file_experiment ON dataset_file (experiment_id);
CREATE INDEX idx_file_component  ON dataset_file (component_id);
