#include "types.h"
#include "stat.h"
#include "user.h"

int main() {
  int pid;
  for (int i = 0; i < 3; i++) {
    pid = fork();
    if (pid == 0) {
      // Assign tickets
      if (i == 0) settickets(getpid(), 5);
      if (i == 1) settickets(getpid(), 10);
      if (i == 2) {
        settickets(getpid(), 1);
        printf(1, "[Child %d] (1 ticket) going to sleep...\n", getpid());
        sleep(200);   // ~2 seconds in xv6
        printf(1, "[Child %d] (1 ticket) woke up! Should get boost now\n", getpid());
      }

      // Workload (lighter for the 1-ticket process)
      if (i == 2) {
        for (volatile int j = 0; j < 100000; j++);
      } else {
        for (volatile int j = 0; j < 500000; j++);
      }

      // Final messages
      if (i == 2)
        printf(1, "[Child %d] finished (1 ticket + boost)\n", getpid());
      else
        printf(1, "[Child %d] finished (%d tickets)\n",
                  getpid(), (i == 0 ? 5 : 10));

      exit();
    }
  }

  // Parent waits for all children
  for (int i = 0; i < 3; i++) wait();
  printf(1, "[Parent] All processes completed\n");
  exit();
}
