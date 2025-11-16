
# CuBLAS-Lite: GPU-Accelerated Vector Operations in CUDA
High‑performance CUDA implementations of three core BLAS‑1 vector operations: **SCAL**, **AXPY**, and **ASUM**.  
This repository includes GPU kernels, CPU baselines, benchmarking results, analytical plots, and performance optimization insights.

---

## 🚀 Overview

**CuBLAS‑Lite** is a compact CUDA learning project focused on implementing essential vector math operations from scratch and benchmarking them against sequential CPU versions.

The project demonstrates:
- CUDA kernel programming  
- Shared vs global memory performance  
- Block/thread configuration tuning  
- Reduction algorithms  
- GPU vs CPU speed comparisons  
- File-based data input/output  
- Benchmark visualization

---

## 📘 Implemented Operations

### **1️⃣ SCAL — Scale Vector**
```
x[i] = α * x[i]
```

### **2️⃣ AXPY — Linear Combination**
```
y[i] = α * x[i] + y[i]
```

### **3️⃣ ASUM — Absolute Sum Reduction**
```
sum = Σ |x[i]|
```

ASUM includes:
- Shared-memory reduction  
- Atomic accumulation of partial sums  
- Comparison with naive non-shared reduction  

---

## 📂 Project Structure

```
cuda-linops/
│
├── src/
│   ├── scal.cu                 # SCAL kernel
│   ├── axpy.cu                 # AXPY kernel
│   ├── asum.cu                 # ASUM kernel (shared memory)
│   ├── main.cu                 # Runs all kernels + benchmarks
│   ├── fileHandling.cpp        # File input/output helpers
│   ├── fileHandling.h
│   └── testSeq.cpp             # Sequential CPU baseline
│
├── data/
│   ├── input_vectors/
│   └── results/
│
├── plots/                      # Benchmark graphs
│   ├── scal_input_vs_duration.png
│   ├── axpy_input_vs_duration.png
│   ├── asum_input_vs_duration.png
│   ├── threads_vs_mean_scal.png
│   ├── threads_vs_mean_axpy.png
│   ├── threads_vs_mean_asum.png
│   ├── cuda_vs_seq_scal.png
│   ├── cuda_vs_seq_axpy.png
│   ├── cuda_vs_seq_asum.png
│   └── shared_vs_nonshared_asum.png
│
└── README.md
```

---

## ⚙️ Build Instructions

### **Requirements**
- NVIDIA GPU  
- CUDA Toolkit  
- `nvcc` compiler  
- C++17+ compiler  

### **Compile**
```bash
nvcc main.cu fileHandling.cpp -o cuda_linops
```

### **Run**
```bash
./cuda_linops
```

Outputs will be written to the `data/results/` directory.

---

## 🧪 Testing & Validation

### **CPU Baseline**
Located in `testSeq.cpp`  
Used to validate correctness and compare performance.

### **GPU Benchmarking**
- Varying vector sizes from 25 → 16384 elements  
- Tests performance for each kernel  
- Measures:
  - Kernel time  
  - Memory copy time  
  - Total execution time  

### **ASUM Variants Tested**
- With shared memory  
- Without shared memory (naive)  
- CPU sequential  
- Final comparison graph included  

---

## 📊 Performance Highlights

### **SCAL & AXPY**
- Strong linear scaling  
- Optimal performance near **256–512 threads per block**  
- GPU outperforms CPU significantly as input size increases  

### **ASUM**
- Shared-memory version is **~2× faster**  
- Reduction tree minimizes global memory access  
- Demonstrates why shared memory is essential for reductions  

### **GPU vs CPU**
- GPU dominates CPU for medium/large workloads  
- CPU only competitive at extremely tiny inputs due to kernel-launch overhead  

---

## 📝 Example Kernel (AXPY)

```cuda
__global__ void axpy_kernel(float *x, float *y, float alpha, int n) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx < n) {
        y[idx] += alpha * x[idx];
    }
}
```

---

## 📈 Included Plots

The `plots/` directory contains benchmark graphs for:

- Input size vs execution time  
- Threads per block vs mean duration  
- GPU vs CPU (per operation)  
- Shared vs non-shared memory (ASUM)  


---

## 🏁 Conclusion

CuBLAS‑Lite demonstrates:
- How CUDA accelerates fundamental vector operations  
- Impact of launch configuration on throughput  
- Benefits of shared-memory reductions  
- Huge performance advantages over sequential CPU implementations  

This project serves as both a benchmarking tool and a learning reference for GPU programming fundamentals.

---
