-- Semantic Threshold Index Schema

CREATE TABLE thresholds (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    threshold_value REAL,
    description TEXT
);

CREATE TABLE states (
    id INTEGER PRIMARY KEY,
    state_name TEXT NOT NULL,
    description TEXT
);

CREATE TABLE transitions (
    id INTEGER PRIMARY KEY,
    threshold_id INTEGER,
    from_state INTEGER,
    to_state INTEGER,
    trigger_condition TEXT,
    FOREIGN KEY (threshold_id) REFERENCES thresholds(id),
    FOREIGN KEY (from_state) REFERENCES states(id),
    FOREIGN KEY (to_state) REFERENCES states(id)
);

-- Optional Seed Data

INSERT INTO thresholds (name, threshold_value, description)
VALUES ('Activation Boundary', 0.75, 'Point at which system shifts state');

INSERT INTO states (state_name, description)
VALUES ('Stable', 'Baseline condition'),
       ('Activated', 'Post-threshold state');

INSERT INTO transitions (threshold_id, from_state, to_state, trigger_condition)
VALUES (1, 1, 2, 'Value exceeds 0.75');
