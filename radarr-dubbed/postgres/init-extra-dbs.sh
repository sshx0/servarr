#!/bin/sh
(
  set -eu
  if [ -n "${POSTGRES_EXTRA_DBS:-}" ]; then
    for db in $(echo "$POSTGRES_EXTRA_DBS" | tr ',' ' '); do
      psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
        -c "CREATE DATABASE \"$db\" OWNER \"$POSTGRES_USER\";"
    done
  fi
)
