DROP TABLE IF EXISTS warnings;
DROP TABLE IF EXISTS discord_agent;
DROP TABLE IF EXISTS discord_bot;

CREATE TABLE discord_bot (
    discord_id  BIGINT PRIMARY KEY,
    coins       BIGINT NOT NULL DEFAULT 0 CHECK (coins >= 0),
    xp          INTEGER NOT NULL DEFAULT 0,
    joined_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE warnings (
    discord_id       BIGINT NOT NULL REFERENCES discord_bot (discord_id),
    guild           BIGINT NOT NULL,
    reason           TEXT NOT NULL,
    warnings_number  BIGSERIAL PRIMARY KEY
);

CREATE TABLE discord_agent(
    discord_id BIGINT NOT NULL REFERENCES discord_bot(discord_id) ,
    authorize_code TEXT ,
    web_username TEXT ,
    coins BIGINT NOT NULL DEFAULT 0 ,
    xp INTEGER NOT NULL CHECK (xp>0)
);



INSERT INTO discord_bot (discord_id, coins) VALUES
    (111, 500),
    (222, 0),
    (333, 1200);

INSERT INTO warnings (discord_id, guild, reason) VALUES
    (111, 999, 'spamming in #general'),
    (111, 999, 'posting links');


SELECT * FROM discord_bot;

SELECT * FROM warnings;

SELECT * FROM discord_agent;
