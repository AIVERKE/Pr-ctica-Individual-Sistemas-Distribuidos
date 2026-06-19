#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "Compilando..."
mpic++ comunicacion.cpp -o comunicacion

echo "Ejecutando con 2 procesos MPI..."
mpirun -np 2 ./comunicacion
