DROP TABLE IF EXISTS web_users;

CREATE TABLE web_users (
    user_id     BIGSERIAL PRIMARY KEY,
    username    TEXT NOT NULL UNIQUE,
    email       TEXT NOT NULL UNIQUE,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

INSERT INTO web_users (username, email) VALUES
    ('Linux',  'linux.goat@gmail.com'),
    ('Engine', 'engine.goat@gmail.com');


SELECT * FROM web_users;
