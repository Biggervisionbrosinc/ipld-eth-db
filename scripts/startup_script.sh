#!/bin/sh
# Runs the db migrations
set +x

VDB_PG_CONNECT="postgresql://$DATABASE_USER:$DATABASE_PASSWORD@$DATABASE_HOSTNAME:$DATABASE_PORT/$DATABASE_NAME?sslmode=disable"

echo "Running database migrations"
if ./goose -dir migrations postgres "$VDB_PG_CONNECT" up; then
    echo "Migration process ran successfully"
    exec tail -f /dev/null
else
    echo "Could not run migrations. Are the database details correct?"
    exit 1
fi
