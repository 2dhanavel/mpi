sudo apt install python3
sudo apt install -y -qq mpich
sudo apt install python3-pip
gedit mpi_ex.py
from mpi4py import MPI
comm=MPI.COMM_WORLD
rank=comm.GET_RANK()
size=comm.GET_SIZE()
printf(f"hello from process {rank} out {size}")
mpirun -np 4 python3 mpi_ex.py
openmpi from this
sudo apt update
sudo apt install libomp-dev -y

nano s.cpp        # (Paste the above code and save)

gcc -fopenmp -O2 s.cpp -o s.out

# Run with 4 threads
OMP_NUM_THREADS=4 ./s.out

#include <iostream>
#include <omp.h>
using namespace std;

int main() {
    // Set up parallel region
    #pragma omp parallel
    {
        int thread_id = omp_get_thread_num();
        int total_threads = omp_get_num_threads();

        cout << "Hello from thread " << thread_id
             << " of " << total_threads << endl;
    }
    return 0;
}
