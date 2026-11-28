CREATE TABLE discord(discord_id BIGINT PRIMARY KEY,
                                       coins BIGINT NOT NULL DEFAULT 0 CHECK (coins >= 0) , xp INTEGER NOT NULL DEFAULT 0,
                                                                                                                        joined_at TIMESTAMPTZ NOT NULL DEFAULT now());


CREATE TABLE warnings(discord_id BIGINT NOT NULL,
                                        guild BIGINT NOT NULL,
                                                     reason TEXT NOT NULL,
                                                                 warnings_number BIGSERIAL PRIMARY KEY);


INSERT INTO discord (discord_id, coins)
VALUES (111, 500),
       (222, 0) ,
       (333, 1200);


INSERT INTO warnings (discord_id, guild, reason)
VALUES (111, 999, 'spamming in #general'),
       (111, 999, 'posting links');


SELECT *
FROM discord;


SELECT *
FROM warnings;
