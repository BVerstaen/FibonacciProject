Console.WriteLine(fib(10));

int fib(int n)
{
    int a = 0;
    int b = 1;
    int temp = 0;

    for (int i = 0; i < n; i++)
    {
        temp = a;
        a = b;
        b += temp;
    }

    return a;
}