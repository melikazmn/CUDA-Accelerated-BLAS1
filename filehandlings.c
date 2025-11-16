#include "fileHandling.h"

float* read(char name[], int* returnSize) {
    FILE* fptr;
    fptr = fopen(name, "r");

    //error handling
    if (fptr == NULL) {
        printf("File could not be opened!\n");
        return NULL;
    }
    printf("File opened successfully\n");

    int size;
    fscanf(fptr, "%d", &size);
    float* arr = (float*)malloc(size * sizeof(float));
    for (int i = 0; i < size; ++i) {
        fscanf(fptr, "%f", &arr[i]);
    }

    *returnSize = size;
    return arr;
}


void write(float* arr, int size, char name[]) {
    // creating file
    FILE* fptr = fopen(name, "w");
    if (fptr == NULL) {
        printf("File could not be created \n");
        return;
    }
    printf("File created successfully\n");

    //writing to file
    for (int i = 0; i < size; ++i) {
        fprintf(fptr, "%f ", arr[i]);
    }
}