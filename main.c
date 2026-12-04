#include <stdio.h>

void greet(const char *name) {
  printf("hello, %s!\n", name);
}

int main(void) { 
  greet("Golf");
  return 0;
}
