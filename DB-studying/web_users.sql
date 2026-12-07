DROP TABLE IF EXISTS web_users;

CREATE TABLE web_users (
    user_id     BIGSERIAL PRIMARY KEY,
    username    TEXT NOT NULL UNIQUE,
    email       TEXT NOT NULL UNIQUE,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

INSERT INTO web_users (username, email) VALUES
    ('Linux',  'linux.goat@gmail.com'),
    ('pablothetlost' , 'pablo.pablo@gmail.com'),
    ('randombird' , 'randombird.solsrng@gmail.com'),
    ('goat' , 'goat.goat@gmail.com'),
    ('Engine', 'engine.goat@gmail.com');


SELECT user_id , email FROM web_users
WHERE username = 'Engine';


SELECT * FROM web_users;

SELECT * FROM web_users
ORDER BY username ASC;

SELECT * FROM web_users
ORDER BY user_id DESC
LIMIT 2;
