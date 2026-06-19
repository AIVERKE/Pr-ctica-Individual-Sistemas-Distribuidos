#include <iostream>
#include <mpi.h>
#include <string>

using namespace std;

int main(int argc, char **argv) {
    MPI_Init(&argc, &argv);

    int rank, size;
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);

    if (size < 2) {
        if (rank == 0) {
            cerr << "Este programa requiere al menos 2 procesos." << endl;
        }
        MPI_Finalize();
        return 1;
    }

    char proc_name[MPI_MAX_PROCESSOR_NAME];
    int name_len;
    MPI_Get_processor_name(proc_name, &name_len);

    const int TAG = 0;

    if (rank == 0) {
        string menv = "Consulta desde " + string(proc_name);
        MPI_Send(menv.c_str(), static_cast<int>(menv.length()) + 1, MPI_CHAR, 1, TAG, MPI_COMM_WORLD);
        cout << "[Rank 0] Mensaje enviado a rank 1." << endl;

        char rrec[100];
        MPI_Recv(rrec, 100, MPI_CHAR, 1, TAG, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        cout << "[Rank 0] Respuesta recibida: " << rrec << endl;
    } else if (rank == 1) {
        char mrec[100];
        MPI_Recv(mrec, 100, MPI_CHAR, 0, TAG, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        cout << "[Rank 1 - " << proc_name << "] Consulta recibida: " << mrec << endl;

        string renv = "Respuesta procesada en " + string(proc_name);
        MPI_Send(renv.c_str(), static_cast<int>(renv.length()) + 1, MPI_CHAR, 0, TAG, MPI_COMM_WORLD);
    }

    MPI_Finalize();
    return 0;
}
