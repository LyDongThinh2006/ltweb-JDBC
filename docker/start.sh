#!/bin/sh
set -eu

: "${DB_HOST:?}" "${POSTGRES_DB:?}" "${POSTGRES_USER:?}" "${POSTGRES_PASSWORD:?}"
db_port=${DB_PORT:-5432}
ssl_mode=${DB_SSLMODE:-prefer}

PGHOST="$DB_HOST" PGPORT="$db_port" PGDATABASE="$POSTGRES_DB" \
    PGUSER="$POSTGRES_USER" PGPASSWORD="$POSTGRES_PASSWORD" PGSSLMODE="$ssl_mode" \
    PGCONNECT_TIMEOUT=10 psql -X --set=ON_ERROR_STOP=1 --file=/opt/jdbc/init-db.sql

export DB_URL="jdbc:postgresql://${DB_HOST}:${db_port}/${POSTGRES_DB}?sslmode=${ssl_mode}"
export DB_USER="$POSTGRES_USER" DB_PASSWORD="$POSTGRES_PASSWORD"
exec catalina.sh run
