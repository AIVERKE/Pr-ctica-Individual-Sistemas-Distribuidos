# Práctica Individual — Sistemas Distribuidos (SIS-371)

**Autor:** Diego Andres Gutierrez Flores  
**Curso:** SIS-371 — Sistemas Distribuidos  
**Fecha:** 19 de junio de 2026

Repositorio con la implementación y documentación de cinco ejercicios sobre comunicación distribuida, paralelismo, concurrencia, replicación de bases de datos y Data Warehouse académico.

---

## Estructura del repositorio

```
practica-individual/
├── README.md                      # Este archivo
├── figura-1.png / figura-2.png    # Capturas del Ejercicio 1 (MPI)
├── ejercicio1/                      # Comunicación MPI (C++)
├── ejercicio2/                      # Cálculo paralelo de π
├── clasePingPong/                   # Ping Pong con hilos (Visual Studio)
├── ejercicio4/                      # Replicación PostgreSQL (Docker)
├── ejercicio5/                      # Data Warehouse SQL Server (Docker)
└── Informe-Practica-Individual/   # Informe LaTeX IEEE + PDF
```

---

## Requisitos generales

| Herramienta | Ejercicios | Instalación (WSL/Ubuntu) |
|-------------|------------|---------------------------|
| **WSL 2** | 1, 2, 4, 5 | `wsl --install` (Windows) |
| **Docker** | 4, 5 | `sudo apt install docker.io` |
| **Python 3** | 2 | `sudo apt install python3` |
| **GCC + OpenMP** | 2 | `sudo apt install gcc libgomp1` |
| **OpenMPI + mpi4py** | 1, 2 | `sudo apt install openmpi-bin libopenmpi-dev python3-mpi4py` |
| **Visual Studio** | 3 | Windows, .NET Framework 4.5+ |
| **LaTeX (opcional)** | Informe | `sudo apt install texlive-latex-extra texlive-lang-spanish texlive-pictures` |

> **Ruta WSL del proyecto** (ajusta si clonas en otra ubicación):
> ```bash
> cd "/mnt/c/Users/lenovo/Documents/Proyectos/371-Sistemas Distribuidos/practica-individual"
> ```

---

## Ejercicio 1 — Comunicación MPI entre procesos

**Objetivo:** Envío y recepción de mensajes entre procesos MPI usando `MPI_Send` y `MPI_Recv` (comunicación punto a punto síncrona).

**Ubicación:** [`ejercicio1/`](ejercicio1/)

| Archivo | Descripción |
|---------|-------------|
| `comunicacion.cpp` | Rank 0 envía consulta; rank 1 responde |
| `run.sh` | Compila con `mpic++` y ejecuta con `mpirun -np 2` |

### Instalación (WSL, una sola vez)

```bash
sudo apt update
sudo apt install -y openmpi-bin libopenmpi-dev
```

### Ejecución local (2 procesos en la misma máquina)

```bash
cd ejercicio1
chmod +x run.sh
./run.sh
```

Equivalente manual:

```bash
cd ejercicio1
mpic++ comunicacion.cpp -o comunicacion
mpirun -np 2 ./comunicacion
```

### Salida esperada

```
[Rank 1 - YOGA] Consulta recibida: Consulta desde YOGA
[Rank 0] Mensaje enviado a rank 1.
[Rank 0] Respuesta recibida: Respuesta procesada en YOGA
```

El hostname (`YOGA`) proviene de `MPI_Get_processor_name`. El orden de las líneas puede variar porque ambos procesos corren en paralelo.

### Ejecución en dos máquinas (opcional)

Para desplegar entre laptop y VM en red (como en el informe):

1. Generar claves SSH: `ssh-keygen -t rsa` y `ssh-copy-id mcmt@192.168.0.25`
2. Compilar en **la misma ruta absoluta** en ambos nodos
3. Transferir el binario: `scp comunicacion mcmt@192.168.0.25:/ruta/igual/`
4. Ejecutar: `mpirun -np 2 --hostfile hostfile ./comunicacion`

**Figuras de referencia:** [`figura-1.png`](figura-1.png) (claves RSA), [`figura-2.png`](figura-2.png) (ejecución MPI en red).

---

## Ejercicio 2 — Cálculo paralelo de π

**Objetivo:** Comparar rendimiento de hilos, multiprocessing, MPI y OpenMP calculando π por integración numérica.

**Ubicación:** [`ejercicio2/`](ejercicio2/)

### Instalación de dependencias (WSL, una sola vez)

```bash
sudo apt update
sudo apt install -y python3 gcc libgomp1 openmpi-bin openmpi-common libopenmpi-dev python3-mpi4py
```

### Ejecución

```bash
cd ejercicio2

# Secuencial + Hilos + Multiprocessing (N=100M por defecto)
python3 pi_python.py

# Parámetros personalizados
python3 pi_python.py --pasos 100000000 --workers 8

# MPI (8 procesos; --oversubscribe si Open MPI limita slots)
mpirun --oversubscribe -np 8 python3 pi_mpi.py

# OpenMP
gcc -fopenmp pi_openmp.c -o pi_openmp
./pi_openmp
```

| Archivo | Descripción |
|---------|-------------|
| `pi_python.py` | Secuencial, hilos y multiprocessing |
| `pi_mpi.py` | MPI con mpi4py |
| `pi_openmp.c` | OpenMP en C |

---

## Ejercicio 3 — Ping Pong con hilos (Visual Studio)

**Objetivo:** Programa WinForms con comunicación entre hilos (UI + hilo de juego) simulando Ping Pong.

**Ubicación:** [`clasePingPong/WindowsFormsApplication1.sln`](clasePingPong/WindowsFormsApplication1.sln)

### Requisitos

- Windows con **Visual Studio 2012+**
- **.NET Framework 4.5**

### Ejecución

1. Abrir `clasePingPong/WindowsFormsApplication1.sln` en Visual Studio.
2. *(Opcional)* Colocar `foto_estudiante.jpg` y `captura_meet.jpg` en `clasePingPong/WindowsFormsApplication1/` para la pantalla de inicio.
3. Compilar: **Build → Build Solution** (`Ctrl+Shift+B`).
4. Ejecutar: **Debug → Start Debugging** (`F5`).

**Controles en el juego:** flechas ←/→ mueven la paleta; `Esc` vuelve al menú.

**Alternativa sin Visual Studio:**
```powershell
.\clasePingPong\WindowsFormsApplication1\bin\Debug\WindowsFormsApplication1.exe
```

---

## Ejercicio 4 — Replicación maestro-esclavo PostgreSQL

**Objetivo:** Replicación streaming PostgreSQL con Docker (disponibilidad, sincronización y tolerancia a fallos).

**Ubicación:** [`ejercicio4/`](ejercicio4/)

### Puertos

| Rol | Contenedor | Puerto host |
|-----|------------|-------------|
| Maestro | `postgres-primary` | **5434** |
| Réplica | `postgres-replica` | **5435** |

> Se usan 5434/5435 porque 5432/5433 pueden estar ocupados por otras instancias locales.

### Ejecución (WSL)

```bash
cd ejercicio4

chmod +x primary/init-primary.sh replica/entrypoint-replica.sh scripts/*.sh

# Levantar clúster
docker compose up -d

# Verificar estado
docker compose ps

# Prueba de sincronización (INSERT en maestro → SELECT en réplica)
bash scripts/test-replicacion.sh

# Simular fallo del maestro y promoción de réplica
bash scripts/simular-fallo.sh

# Reiniciar entorno limpio (tras failover)
docker compose down -v
docker compose up -d
```

### Conexión manual

```bash
# Maestro (lectura/escritura)
docker exec -it postgres-primary psql -U admin -d distribuidos

# Réplica (solo lectura en modo standby)
docker exec -it postgres-replica psql -U admin -d distribuidos
```

---

## Ejercicio 5 — Data Warehouse académico (SQL Server)

**Objetivo:** DW con esquema estrella (Staging → ETL → OLAP) en SQL Server 2022.

**Ubicación:** [`ejercicio5/`](ejercicio5/)

### Configuración inicial

```bash
cd ejercicio5
cp .env.example .env
# Editar .env si deseas cambiar MSSQL_SA_PASSWORD (mín. 8 chars, mayús/minús/número/símbolo)
```

### Ejecución (WSL)

```bash
chmod +x scripts/setup.sh
bash scripts/setup.sh
```

El script levanta Docker, espera a SQL Server y ejecuta los 7 scripts SQL en orden (`01` … `07`).

### Conexión

| Parámetro | Valor |
|-----------|-------|
| Servidor | `localhost,1436` |
| Usuario | `sa` |
| Contraseña | La definida en `.env` |
| Base de datos DW | `DW_Academico` |
| Base de datos Staging | `Staging` |

Herramientas compatibles: **Azure Data Studio**, **SSMS** o `sqlcmd` dentro del contenedor:

```bash
docker exec -it sqlserver-dw /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "TU_PASSWORD" -d DW_Academico
```

### Detener

```bash
docker compose down      # conservar datos
docker compose down -v   # eliminar volumen
```

---

## Informe LaTeX (IEEE)

**Ubicación:** [`Informe-Practica-Individual/`](Informe-Practica-Individual/)

Informe en formato IEEE (una columna) con los cinco problemas, figuras PNG, diagramas TikZ y tablas de resultados.

### Compilar el PDF (WSL)

```bash
cd Informe-Practica-Individual
make
```

Salida: `informe-practica-individual.pdf`

Si ya existe el PDF compilado, puedes abrirlo directamente sin recompilar.

---

## Resumen rápido de comandos

```bash
# Ejercicio 1
cd ejercicio1 && ./run.sh

# Ejercicio 2
cd ejercicio2 && python3 pi_python.py && mpirun --oversubscribe -np 8 python3 pi_mpi.py

# Ejercicio 4
cd ejercicio4 && docker compose up -d && bash scripts/test-replicacion.sh

# Ejercicio 5
cd ejercicio5 && cp .env.example .env && bash scripts/setup.sh

# Informe
cd Informe-Practica-Individual && make
```

---

## Notas para clonar el repositorio

1. **No subas `.env`** con contraseñas reales; usa `.env.example` como plantilla (incluido en ejercicio5).
2. Los binarios de Visual Studio (`bin/`, `obj/`) están en `.gitignore`.
3. Archivos auxiliares de LaTeX (`.aux`, `.log`) también se ignoran; el PDF puede commitearse o generarse con `make`.
4. Las imágenes del Ping Pong (`foto_estudiante.jpg`, `captura_meet.jpg`) son opcionales y locales.

---

## Licencia y uso académico

Material desarrollado como práctica individual para SIS-371. Uso libre con fines educativos citando la autoría.
