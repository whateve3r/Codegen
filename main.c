#include <stdio.h>

extern int function1(int* a, int n);

int main()
{
    int a[] = {1, 2};
    int n = 2;

    printf("Result = %d\n", function1(a, n) );

    return 0;
}