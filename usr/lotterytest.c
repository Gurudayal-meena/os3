#include "types.h"
#include "stat.h"
#include "user.h"

int main() {
  int pid;
  for (int i = 0; i < 3; i++) {
    pid = fork();
    if (pid == 0) {
      if (i == 0) settickets(getpid(), 5);
      if (i == 1) settickets(getpid(), 10);
      if (i == 2) settickets(getpid(), 1);

      printf(1, "Process %d started (%d tickets)\n",
                getpid(), (i == 0 ? 5 : (i == 1 ? 10 : 1)));

      for (volatile int j = 0; j < 500000; j++);

      printf(1, "Process %d finished (%d tickets)\n",
                getpid(), (i == 0 ? 5 : (i == 1 ? 10 : 1)));
      exit();
    }
  }

  for (int i = 0; i < 3; i++) wait();
  printf(1, "All processes completed\n");
  exit();
}
