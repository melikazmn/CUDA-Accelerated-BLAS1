#include <iostream>
#include <cublas_v2.h>
#include <cuda_runtime.h>

// Error-checking macros for brevity
#define CUDA_CHECK(err)                                                                                                   \
    do                                                                                                                    \
    {                                                                                                                     \
        if (err != cudaSuccess)                                                                                           \
        {                                                                                                                 \
            std::cerr << "CUDA error: " << cudaGetErrorString(err) << " at " << __FILE__ << ":" << __LINE__ << std::endl; \
            exit(EXIT_FAILURE);                                                                                           \
        }                                                                                                                 \
    } while (0)

#define CUBLAS_CHECK(err)                                                                \
    do                                                                                   \
    {                                                                                    \
        if (err != CUBLAS_STATUS_SUCCESS)                                                \
        {                                                                                \
            std::cerr << "CUBLAS error at " << __FILE__ << ":" << __LINE__ << std::endl; \
            exit(EXIT_FAILURE);                                                          \
        }                                                                                \
    } while (0)

float cublas_asum(const float *h_x, int n)
{

    float *d_x = nullptr;
    CUDA_CHECK(cudaMalloc((void **)&d_x, n * sizeof(float)));
    CUDA_CHECK(cudaMemcpy(d_x, h_x, n * sizeof(float), cudaMemcpyHostToDevice));

    cublasHandle_t handle;
    CUBLAS_CHECK(cublasCreate(&handle));

    float result = 0.0f;

    CUBLAS_CHECK(cublasSasum(handle, n, d_x, 1, &result));

    CUBLAS_CHECK(cublasDestroy(handle));
    CUDA_CHECK(cudaFree(d_x));

    return result;
}

int main()
{

    const int n = 1 << 20;
    float *h_x = new float[n];

    for (int i = 0; i < n; ++i)
    {

        h_x[i] = static_cast<float>(i % 100) - 50.0f;
    }

    float result = cublas_asum(h_x, n);
    std::cout << "cuBLAS ASUM result: " << result << std::endl;

    delete[] h_x;
    return 0;
}
