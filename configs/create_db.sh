#!/bin/bash
set -e

# Create multiple databases only if they don't already exist
for db in n8n openwebui; do
  echo "Checking database: $db"
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" -tc "SELECT 1 FROM pg_database WHERE datname = '$db'" | grep -q 1 \
    && echo "Database '$db' already exists, skipping." \
    || (
      echo "Creating database '$db'..."
      psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" <<-EOSQL
        CREATE DATABASE "$db";
EOSQL
    )
done