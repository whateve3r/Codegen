#include <stdio.h>

int function1(int* a, int n)
{
    int result = 0;

    for (int i = 0; i < n; ++i)
    {
        int x = 5;

        for (int j = 0; j < n; ++j)
        {
            if (j % 2 == 0)
                continue;
            result += 2 * 3 * a[j] * x - i - 2;
        }
    }

    return result;
}

int main()
{
    int a[] = {1, 2};
    int n = 2;

    printf("Result = %d\n", function1(a, n) );

    return 0;
}