#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define INT_INPUT_FILE_NAME "inputs/%dint.txt"
#define INT_OUTPUT_FILE_NAME "outputs/%dintT.txt"

#define DOUBLE_INPUT_FILE_NAME "inputs/%ddouble.txt"
#define DOUBLE_OUTPUT_FILE_NAME "outputs/%ddoubleT.txt"

float* read(char name[], int* returnSize);

void write(float* arr, int size, char name[]);
