#include <stdio.h>
#include <math.h>
#include "customBlas.cuh"
#include "fileHandling.h"

int test_saxpy() {
    
    const float alpha = 2.0f;

    for (int i = 5; i <= 14; i++) {
        char input_name[25];
        char output_name[25];
        

        sprintf(input_name, DOUBLE_INPUT_FILE_NAME, i);
        sprintf(output_name, DOUBLE_OUTPUT_FILE_NAME, i);

        int size;
        float* arrX = read(input_name, &size);
        float* arrY = read(input_name, &size);

        saxpy(size, alpha, arrX, 1, arrY, 1);
        
        write(arrY, size, output_name);
    }

    return 0;
}

int main() {

    if (test_saxpy() == 0) {
        printf("SAXPY test passed\n");
    }

    return 0;
}