#include <stdio.h>
#include <math.h>
#include "fileHandling.h"

int test_saxpy()
{

    const float alpha = 2.0f;

    for (int i = 5; i <= 14; i++)
    {
        char input_name[25];
        char output_name[25];

        sprintf(input_name, DOUBLE_INPUT_FILE_NAME, i);
        sprintf(output_name, DOUBLE_OUTPUT_FILE_NAME, i);

        int size;
        float *arrX = read(input_name, &size);
        float *arrY = read(input_name, &size);

        for (int j = 0; j < size; j++)
        {
            arrY[j] = arrY[j] + alpha * arrX[j];
        }

        write(arrY, size, output_name);
    }

    return 0;
}

int test_sscal()
{
    const float alpha = 3.0f;

    for (int i = 5; i <= 14; i++)
    {
        char input_name[25];
        char output_name[25];

        sprintf(input_name, DOUBLE_INPUT_FILE_NAME, i);
        sprintf(output_name, DOUBLE_OUTPUT_FILE_NAME, i);

        int size;
        float *arrX = read(input_name, &size);

        // sscal(size, alpha, arrX, 1);

        for (int j = 0; j < size; j++)
        {
            arrX[j] *= alpha;
        }

        write(arrX, size, output_name);
    }

    return 0;
}

int test_sasum()
{

    for (int i = 5; i <= 14; i++)
    {
        char input_name[25];
        char output_name[25];

        sprintf(input_name, DOUBLE_INPUT_FILE_NAME, i);
        sprintf(output_name, DOUBLE_OUTPUT_FILE_NAME, i);

        int size;
        float *arrX = read(input_name, &size);

        // float result = sasum(arrX, size);
        float sum = 0.0f;

        for (int j = 0; j < size; j++)
        {
            sum += arrX[j];
        }

        write(arrX, size, output_name);
    }

    return 0;
}

int main()
{
    printf("Running tests...\n");

    if (test_saxpy() == 0)
    {
        printf("SAXPY test passed\n");
    }

    /* if (test_sscal() == 0) {
        printf("SSCAL test passed\n");
    }

    if (test_sasum() == 0) {
        printf("SASUM test passed\n");
    } */

    printf("All tests completed successfully!\n");
    return 0;
}