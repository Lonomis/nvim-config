#include <stdio.h>

int main(void) { 
  void greet(const char *name) {
    printf("hello, %s!\n", name);
  }

  greet("Golf");
  return 0;
}
