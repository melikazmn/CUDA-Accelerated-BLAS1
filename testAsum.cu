#include <stdio.h>
#include <math.h>
#include "customBlas.cuh"
#include "fileHandling.h"


int test_sasum() {


    for (int i = 5; i <= 14; i++) {
        char input_name[25];
        char output_name[25];

        sprintf(input_name, DOUBLE_INPUT_FILE_NAME, i);
        sprintf(output_name, DOUBLE_OUTPUT_FILE_NAME, i);

        int size;
        float* arrX = read(input_name, &size);

        float result = sasum(arrX, size);
    }

    return 0;
}

int main() {
    int res = test_sasum();
    if (!res)
        printf("Test Over.");
    return 0;
}