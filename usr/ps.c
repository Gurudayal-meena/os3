#include "types.h"
#include "stat.h"
#include "user.h"

// user-space copy of pstat (keep in sync with your kernel's struct pstat)
struct pstat {
  int pid;             // Process ID
  int ppid;            // Parent process ID
  char name[16];       // Process name
  int state;           // enum procstate value as int
  int syscall_count;   // Number of system calls
};

// IMPORTANT: set to the same value as kernel NPROC (param.h). Default is 64.
#define NPROC 64

// Map enum values -> strings (matches your kernel's proc.c)
static char* state2str(int s) {
  switch (s) {
    case 0: return "UNUSED";
    case 1: return "EMBRYO";
    case 2: return "SLEEPING";
    case 3: return "RUNNABLE";
    case 4: return "RUNNING";
    case 5: return "ZOMBIE";
    default: return "UNKNOWN";
  }
}

int
main(int argc, char *argv[])
{
  struct pstat ptable[NPROC];
  int count, i;

  // call the syscall
  count = getprocinfo(ptable);
  if (count < 0) {
    printf(1, "ps: error retrieving process info\n");
    exit();
  }

  printf(1, "PID\tPPID\tSTATE\t\tSYSCALLS\tNAME\n");
  for (i = 0; i < count; i++) {
    printf(1, "%d\t%d\t%s\t%d\t\t%s\n",
           ptable[i].pid,
           ptable[i].ppid,
           state2str(ptable[i].state),
           ptable[i].syscall_count,
           ptable[i].name);
  }

  exit();
}
