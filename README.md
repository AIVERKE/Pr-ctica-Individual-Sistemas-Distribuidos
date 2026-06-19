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
├── Practica-Individual.txt          # Documentación completa en texto
├── figura-1.png / figura-2.png    # Capturas del Ejercicio 1 (MPI)
├── ejercicio2/                      # Cálculo paralelo de π
├── clasePingPong/                   # Ping Pong con hilos (Visual Studio)
├── ejercicio4/                      # Replicación PostgreSQL (Docker)
├── ejercicio5/                      # Data Warehouse SQL Server (Docker)
└── Informe-Practica-Individual/  # Informe LaTeX IEEE + PDF
```

---

## Requisitos generales

| Herramienta | Ejercicios | Instalación (WSL/Ubuntu) |
|-------------|------------|---------------------------|
| **WSL 2** | 2, 4, 5 | `wsl --install` (Windows) |
| **Docker** | 4, 5 | `sudo apt install docker.io` |
| **Python 3** | 2 | `sudo apt install python3` |
| **GCC + OpenMP** | 2 | `sudo apt install gcc libgomp1` |
| **OpenMPI + mpi4py** | 1, 2 | `sudo apt install openmpi-bin python3-mpi4py` |
| **Visual Studio** | 3 | Windows, .NET Framework 4.5+ |
| **LaTeX (opcional)** | Informe | `sudo apt install texlive-latex-extra texlive-lang-spanish texlive-pictures` |

> **Ruta WSL del proyecto** (ajusta si clonas en otra ubicación):
> ```bash
> cd "/mnt/c/Users/lenovo/Documents/Proyectos/371-Sistemas Distribuidos/practica-individual"
> ```

---

## Ejercicio 1 — Comunicación MPI entre dos máquinas

**Objetivo:** Envío y recepción de mensajes entre procesos MPI en nodos distintos de una red.

**Ubicación:** Código documentado en [`Practica-Individual.txt`](Practica-Individual.txt) e [`Informe-Practica-Individual/informe-practica-individual.pdf`](Informe-Practica-Individual/informe-practica-individual.pdf). Archivo fuente: `comunicacion.cpp`.

### Pasos

1. **Generar claves SSH** (sin passphrase, para automatizar acceso a la VM):
   ```bash
   ssh-keygen -t rsa
   ssh-copy-id mcmt@192.168.0.25
   ```

2. **Compilar** en cada nodo (misma ruta absoluta):
   ```bash
   mkdir -p /home/mcmt/proyecto_mpi
   mpic++ comunicacion.cpp -o comunicacion
   ```

3. **Transferir el binario** a la VM (si compilaste en la laptop):
   ```bash
   scp /home/mcmt/proyecto_mpi/comunicacion mcmt@192.168.0.25:/home/mcmt/proyecto_mpi/
   ```

4. **Ejecutar** con hostfile (2 procesos, uno por máquina):
   ```bash
   mpirun -np 2 --hostfile hostfile ./comunicacion 2>/dev/null
   ```

**Figuras de referencia:** [`figura-1.png`](figura-1.png) (claves RSA), [`figura-2.png`](figura-2.png) (ejecución MPI).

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
