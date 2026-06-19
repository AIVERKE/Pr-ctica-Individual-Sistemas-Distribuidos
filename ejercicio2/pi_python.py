import argparse
import os
import time
from concurrent.futures import ThreadPoolExecutor
from multiprocessing import Pool


def calcular_pi_parcial(inicio, fin, pasos):
    suma = 0.0
    paso = 1.0 / pasos
    for i in range(inicio, fin):
        x = (i + 0.5) * paso
        suma += 4.0 / (1.0 + x * x)
    return suma * paso


def pi_secuencial(pasos):
    inicio_tiempo = time.time()
    pi = calcular_pi_parcial(0, pasos, pasos)
    fin_tiempo = time.time()
    return pi, fin_tiempo - inicio_tiempo


def pi_hilos(pasos, num_hilos):
    rango = pasos // num_hilos
    futuros = []
    pi = 0.0

    inicio_tiempo = time.time()

    with ThreadPoolExecutor(max_workers=num_hilos) as executor:
        for i in range(num_hilos):
            inicio = i * rango
            fin = pasos if i == num_hilos - 1 else (i + 1) * rango
            futuros.append(executor.submit(calcular_pi_parcial, inicio, fin, pasos))

        for futuro in futuros:
            pi += futuro.result()

    fin_tiempo = time.time()
    return pi, fin_tiempo - inicio_tiempo


def tarea_wrapper(args):
    return calcular_pi_parcial(*args)


def pi_multiprocessing(pasos, num_procesos):
    rango = pasos // num_procesos
    tareas = []

    for i in range(num_procesos):
        inicio = i * rango
        fin = pasos if i == num_procesos - 1 else (i + 1) * rango
        tareas.append((inicio, fin, pasos))

    inicio_tiempo = time.time()

    with Pool(processes=num_procesos) as pool:
        resultados = pool.map(tarea_wrapper, tareas)
        pi = sum(resultados)

    fin_tiempo = time.time()
    return pi, fin_tiempo - inicio_tiempo


def main():
    parser = argparse.ArgumentParser(description="Cálculo de pi con distintos enfoques en Python")
    parser.add_argument("--pasos", type=int, default=100_000_000, help="Número de iteraciones")
    parser.add_argument("--workers", type=int, default=None, help="Hilos/procesos a usar")
    args = parser.parse_args()

    workers = args.workers or os.cpu_count() or 4
    pasos = args.pasos

    print(f"N = {pasos:,} | Workers = {workers}\n")

    pi, tiempo = pi_secuencial(pasos)
    print(f"Secuencial:      Pi = {pi:.15f}, Tiempo = {tiempo:.4f}s")

    pi, tiempo = pi_hilos(pasos, workers)
    print(f"Hilos:           Pi = {pi:.15f}, Tiempo = {tiempo:.4f}s")

    pi, tiempo = pi_multiprocessing(pasos, workers)
    print(f"Multiprocessing: Pi = {pi:.15f}, Tiempo = {tiempo:.4f}s")


if __name__ == "__main__":
    main()
