#include <stdio.h>
#include <omp.h>

int main() {
    long pasos = 100000000L;
    double paso = 1.0 / pasos;
    double pi = 0.0;
    double inicio_tiempo, fin_tiempo;

    inicio_tiempo = omp_get_wtime();

    #pragma omp parallel for reduction(+:pi)
    for (long i = 0; i < pasos; i++) {
        double x = (i + 0.5) * paso;
        pi += 4.0 / (1.0 + x * x);
    }

    pi *= paso;
    fin_tiempo = omp_get_wtime();

    printf("OpenMP: Pi = %.15f, Tiempo = %f s\n", pi, fin_tiempo - inicio_tiempo);
    return 0;
}
