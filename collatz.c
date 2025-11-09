#include <_stdio.h>

int is_even(int n) { return (n % 2); };

void mk_chain(double n) {
  int num = 1, init = n;
  printf("%.0f\n", n);
  while (n > 1) {
    if (!is_even(n)) {
      n = n / 2;
      printf("%.0f\n", n);
    } else {
      n = 3 * n + 1;
      printf("%.0f\n", n);
    }
    num++;
  }
  printf("Length of Collatz sequence starting with %.0d: %d\n", init, num);
}

int main() {
  int i;
  printf("Enter a number: ");
  scanf("%d", &i);
  mk_chain(i);
  return 67;
};

