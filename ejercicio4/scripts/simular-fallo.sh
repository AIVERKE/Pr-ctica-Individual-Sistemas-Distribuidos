#!/bin/bash
set -e

export PGPASSWORD=adminpass
REPLICA="docker exec -e PGPASSWORD=adminpass postgres-replica psql -U admin -d distribuidos"
SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "=== Simulacion de fallo del maestro ==="
echo
echo "ADVERTENCIA: Tras promover la replica, reinicie con:"
echo "  cd \"$SCRIPT_DIR\" && docker compose down -v && docker compose up -d"
echo

echo "[1] Deteniendo contenedor maestro (postgres-primary)..."
docker compose -f "$SCRIPT_DIR/docker-compose.yml" stop postgres-primary
echo "Maestro detenido."
echo

echo "[2] Promoviendo replica a maestro (pg_promote)..."
$REPLICA -c "SELECT pg_promote();"
echo "Promocion solicitada."
echo

echo "[3] Esperando finalizacion de promocion (5 s)..."
sleep 5
echo

echo "[4] INSERT en replica promovida (ahora acepta escrituras):"
$REPLICA -c "INSERT INTO registros (descripcion) VALUES ('Registro tras failover - replica promovida - $(date +%H:%M:%S)');"
echo

echo "[5] Registros en nodo promovido:"
$REPLICA -c "SELECT id, descripcion, creado_en FROM registros ORDER BY id;"
echo

echo "[6] Verificando que ya no es standby:"
$REPLICA -c "SELECT pg_is_in_recovery() AS en_modo_recovery;"
echo

echo "=== Simulacion de fallo completada ==="
echo "La replica fue promovida y sigue disponible para lectura/escritura."
