#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f .env ]; then
    set -a
    source <(sed 's/\r$//' .env)
    set +a
else
    echo "Error: archivo .env no encontrado. Copie .env.example a .env"
    exit 1
fi

SQLCMD="/opt/mssql-tools18/bin/sqlcmd"
CONTAINER="sqlserver-dw"
PORT="${MSSQL_PORT:-1436}"

echo "=== Ejercicio 5: Data Warehouse Academico ==="
echo "Levantando SQL Server en puerto $PORT..."

docker compose up -d

echo "Esperando a que SQL Server este listo..."
RETRIES=0
until docker exec "$CONTAINER" $SQLCMD -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -Q "SELECT 1" >/dev/null 2>&1; do
    RETRIES=$((RETRIES + 1))
    if [ $RETRIES -ge 30 ]; then
        echo "Error: SQL Server no respondio a tiempo."
        docker compose logs --tail 30
        exit 1
    fi
    sleep 5
done

echo "SQL Server listo. Ejecutando scripts..."

for script in 01_create_database.sql 02_create_staging.sql 03_seed_staging.sql 04_create_dimensions.sql 05_create_facts.sql 06_etl_load.sql 07_queries_olap.sql; do
    echo "--- Ejecutando $script ---"
    docker exec "$CONTAINER" $SQLCMD -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -b -i "/sql/$script"
done

echo
echo "=== Resumen de tablas DW ==="
docker exec "$CONTAINER" $SQLCMD -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -d DW_Academico -Q "
SELECT 'DimCarrera' AS tabla, COUNT(*) AS filas FROM DimCarrera
UNION ALL SELECT 'DimDocente', COUNT(*) FROM DimDocente
UNION ALL SELECT 'DimMateria', COUNT(*) FROM DimMateria
UNION ALL SELECT 'DimEstudiante', COUNT(*) FROM DimEstudiante
UNION ALL SELECT 'FactNotas', COUNT(*) FROM FactNotas
UNION ALL SELECT 'FactAsistencia', COUNT(*) FROM FactAsistencia;
"

echo
echo "=== Setup completado ==="
echo "Conexion: localhost,$PORT | Usuario: sa | BD: DW_Academico"
