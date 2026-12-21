CREATE TABLE IF NOT EXISTS lab_notes (
    id BIGSERIAL PRIMARY KEY,
    note TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO lab_notes (note)
VALUES
    ('Database initialized from Dockerfile'),
    ('Connected through CloudBeaver');
