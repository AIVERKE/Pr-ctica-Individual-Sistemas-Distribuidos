#!/bin/bash
set -e

export PGPASSWORD=adminpass
PRIMARY="docker exec -e PGPASSWORD=adminpass postgres-primary psql -U admin -d distribuidos"
REPLICA="docker exec -e PGPASSWORD=adminpass postgres-replica psql -U admin -d distribuidos"

echo "=== Prueba de replicacion maestro-esclavo ==="
echo

echo "[1] Estado de replicacion en el maestro (pg_stat_replication):"
$PRIMARY -c "SELECT pid, usename, application_name, client_addr, state, sync_state FROM pg_stat_replication;"
echo

echo "[2] Registros iniciales en maestro:"
$PRIMARY -c "SELECT id, descripcion, creado_en FROM registros ORDER BY id;"
echo

echo "[3] Registros iniciales en replica:"
$REPLICA -c "SELECT id, descripcion, creado_en FROM registros ORDER BY id;"
echo

echo "[4] INSERT en maestro..."
$PRIMARY -c "INSERT INTO registros (descripcion) VALUES ('Registro de prueba desde maestro - $(date +%H:%M:%S)');"
echo "INSERT completado."
echo

echo "[5] Esperando propagacion WAL (2 s)..."
sleep 2
echo

echo "[6] Verificando registro en replica:"
$REPLICA -c "SELECT id, descripcion, creado_en FROM registros ORDER BY id;"
echo

MASTER_COUNT=$($PRIMARY -t -c "SELECT COUNT(*) FROM registros;")
REPLICA_COUNT=$($REPLICA -t -c "SELECT COUNT(*) FROM registros;")

echo "[7] Conteo maestro: $MASTER_COUNT | Conteo replica: $REPLICA_COUNT"

if [ "$MASTER_COUNT" = "$REPLICA_COUNT" ]; then
    echo "RESULTADO: Sincronizacion OK - ambos nodos tienen los mismos registros."
else
    echo "RESULTADO: ERROR - los conteos no coinciden."
    exit 1
fi

echo
echo "[8] Intentando INSERT en replica (debe fallar - solo lectura):"
if $REPLICA -c "INSERT INTO registros (descripcion) VALUES ('Intento en replica');" 2>&1; then
    echo "ADVERTENCIA: la replica acepto escritura (no deberia en modo standby)."
else
    echo "Esperado: replica en modo standby rechaza escrituras."
fi

echo
echo "=== Prueba de replicacion completada ==="
