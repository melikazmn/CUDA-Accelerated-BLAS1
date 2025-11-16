#include <stdio.h>
#include <math.h>
#include "customBlas.cuh"
#include "fileHandling.h"

int test_sscal() {
    const float alpha = 3.0f;

    for (int i = 5; i <= 14; i++) {
        char input_name[25];
        char output_name[25];


        sprintf(input_name, DOUBLE_INPUT_FILE_NAME, i);
        sprintf(output_name, DOUBLE_OUTPUT_FILE_NAME, i);

        int size;
        float* arrX = read(input_name, &size);

        sscal(size, alpha, arrX, 1);

    }

    return 0;
}

int main() {

    if (test_sscal() == 0) {
        printf("SSCAL test passed\n");
    }

    return 0;
}