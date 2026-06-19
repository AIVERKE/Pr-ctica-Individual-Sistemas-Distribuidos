#!/bin/bash
set -e

PRIMARY_HOST="${PRIMARY_HOST:-postgres-primary}"
MAX_RETRIES=60
RETRY=0

echo "Esperando al maestro ($PRIMARY_HOST)..."

while [ $RETRY -lt $MAX_RETRIES ]; do
    if pg_isready -h "$PRIMARY_HOST" -p 5432 -U replicator >/dev/null 2>&1; then
        echo "Maestro disponible."
        break
    fi
    RETRY=$((RETRY + 1))
    sleep 2
done

if [ $RETRY -eq $MAX_RETRIES ]; then
    echo "Error: el maestro no respondio a tiempo."
    exit 1
fi

if [ ! -f /var/lib/postgresql/data/PG_VERSION ]; then
    echo "Clonando datos del maestro con pg_basebackup..."
    rm -rf /var/lib/postgresql/data/*
    pg_basebackup -h "$PRIMARY_HOST" -D /var/lib/postgresql/data -U replicator -Fp -Xs -P -R
    chown -R postgres:postgres /var/lib/postgresql/data
    chmod 700 /var/lib/postgresql/data
fi

echo "Iniciando replica en modo standby..."
exec gosu postgres postgres
