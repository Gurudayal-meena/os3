#include "types.h"
#include "stat.h"
#include "user.h"

#define N 3   // number of children

int main() {
  int tickets[N] = {5, 10, 20};
  int pid;

  for (int i = 0; i < N; i++) {
    pid = fork();
    if (pid == 0) {  // child
      settickets(getpid(), tickets[i]);

      // some busy work
      for (long long j = 0; j < 10000000LL; j++);

      printf(1, "Child %d done (tickets %d)\n", getpid(), tickets[i]);
      exit();
    }
  }

  for (int i = 0; i < N; i++) {
    wait();
  }

  printf(1, "lotterystats finished\n");
  exit();
}
