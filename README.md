# ipld-eth-db

PostgreSQL schemas and migrations for storing IPLD Ethereum data.

## Database UML

![Database schema diagram](vulcanize_db.png)

## Run locally

Run these commands from the repository root with Docker and Docker Compose installed. Use one of these setups at a time. Both bind the database to `127.0.0.1:8077` and use development credentials.

### Use the published migration image

```bash
docker compose up -d
docker compose logs migrations
```

The image tag and database settings are in [docker-compose.yml](./docker-compose.yml).

### Build the migration image from this checkout

```bash
docker compose -f docker-compose.test.yml up -d --build
docker compose -f docker-compose.test.yml logs migrations
```

Use this setup to run migrations from the working tree. The [Dockerfile](./Dockerfile) downloads an x86-64 Goose executable.

### Stop or reset

To stop the published-image setup and keep its database volume, run:

```bash
docker compose stop
```

For the local-build setup, run `docker compose -f docker-compose.test.yml stop`. To resume, use the same Compose file you started with.

To intentionally delete the local database and start fresh, run `docker compose down --volumes --remove-orphans` with the matching Compose file. This permanently deletes the database volume.
