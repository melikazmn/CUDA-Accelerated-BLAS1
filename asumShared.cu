#include <iostream>
#include "cuda_utils.cuh"
#include "asum.cuh"

template <typename T>
__global__ void cuda_asum(const T* d_x, T* d_partial_sums, int n) {
    extern __shared__ T shared_data[]; 
    int tid = threadIdx.x;
    int idx = blockIdx.x * blockDim.x + threadIdx.x;

    shared_data[tid] = (idx < n) ? fabsf(d_x[idx]) : 0.0f;
    __syncthreads();

    for (int stride = blockDim.x / 2; stride > 0; stride >>= 1) {
        if (tid < stride) {
            shared_data[tid] += shared_data[tid + stride];
        }
        __syncthreads();
    }

    if (tid == 0) {
        d_partial_sums[blockIdx.x] = shared_data[0];
    }
}

float sasum(const float* h_x, int n) {
    const int BLOCK_SIZE = 256;  
    int num_blocks = (n + BLOCK_SIZE - 1) / BLOCK_SIZE;


    float* d_x;
    float* d_partial_sums;
    cudaMalloc(&d_x, n * sizeof(float));
    cudaMalloc(&d_partial_sums, num_blocks * sizeof(float));

  
    cudaMemcpy(d_x, h_x, n * sizeof(float), cudaMemcpyHostToDevice);

  
    cuda_asum<float><<<num_blocks, BLOCK_SIZE, BLOCK_SIZE * sizeof(float)>>>(d_x, d_partial_sums, n);

    float* h_partial_sums = new float[num_blocks];
    cudaMemcpy(h_partial_sums, d_partial_sums, num_blocks * sizeof(float), cudaMemcpyDeviceToHost);

    float result = 0.0f;
    for (int i = 0; i < num_blocks; ++i) {
        result += h_partial_sums[i];
    }

    delete[] h_partial_sums;
    cudaFree(d_x);
    cudaFree(d_partial_sums);

    return result;
}
