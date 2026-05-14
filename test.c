#include <stdio.h>

int main(void) {
  int i = 100000000;
  while (i > 0) {
    i -= 1;
  }
  printf("Done\n");
}
