#!/bin/bash
set -e

# Inicia SQL Server (entrypoint original)
 /opt/mssql/bin/sqlservr &

echo "Aguardando SQL Server subir..."
sleep 25

/opt/mssql-tools18/bin/sqlcmd \
  -S localhost \
  -U sa \
  -P "$MSSQL_SA_PASSWORD" \
  -C \
  -i /docker-entrypoint-initdb.d/init.sql

wait
