import os
import sys
import time

from mpi4py import MPI

comm = MPI.COMM_WORLD
rank = comm.Get_rank()
size = comm.Get_size()


def obtener_pasos():
    if len(sys.argv) > 1:
        return int(sys.argv[1])
    return int(os.environ.get("PASOS", "100000000"))


pasos = obtener_pasos()
paso = 1.0 / pasos
suma_local = 0.0

if rank == 0:
    inicio_tiempo = time.time()

for i in range(rank, pasos, size):
    x = (i + 0.5) * paso
    suma_local += 4.0 / (1.0 + x * x)

pi_local = suma_local * paso
pi_total = comm.reduce(pi_local, op=MPI.SUM, root=0)

if rank == 0:
    fin_tiempo = time.time()
    print(f"MPI: Pi = {pi_total:.15f}, Tiempo = {fin_tiempo - inicio_tiempo:.4f}s")
