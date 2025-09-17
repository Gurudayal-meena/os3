#include "types.h"
#include "stat.h"
#include "user.h"

int
main(int argc, char *argv[])
{
  if(argc < 2){
    printf(1, "Usage: srand <seed>\n");
    exit();
  }
  int seed = atoi(argv[1]);
  srand(seed);   // syscall
  printf(1, "Random seed set to %d\n", seed);
  exit();
}
