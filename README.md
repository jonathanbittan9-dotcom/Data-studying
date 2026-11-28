# docker-studying

A Discord bot (discord.py + PostgreSQL), run with Docker Compose.
It's the learning ground for a bigger bot with an AI agent, minigames and an economy.

## Layout

```
bot/                 the bot package (python -m bot)
├── __main__.py      entry point
├── handle_db.py     PostgreSQL connection pool
├── logs_setup.py    colored logging
└── cogs/            one file per feature (slash commands)
db/init/             SQL run automatically on a fresh database
docker-studying/     old Docker exercises, not used by the bot
DB-studying/         database exercises, not used by the bot
compose.yml          bot + db for local development
Dockerfile           the bot image
```

## Run it

```bash
cp .env.example .env        # then fill in the values
docker compose up -d --build
docker compose logs -f bot
```

`DISCORD_TOKEN` and `POSTGRES_PASSWORD` are required. Compose refuses to start without them.

The database is reachable from your PC at `localhost:5434` (user `postgres`, database `botdb`).

## Releases

Commits follow [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, ...).
Merging to `main` makes commitizen tag a new version and the `docker` workflow
pushes the image to `ghcr.io/jonathanbittan9-dotcom/docker-studying`.
