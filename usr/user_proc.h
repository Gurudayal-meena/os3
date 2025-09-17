#ifndef USER_PROC_H
#define USER_PROC_H

#define MAX_PROCS 64

struct uproc {
    int pid;
    int ppid;
    char name[16];
    char state[16];
    int syscall_count;
    int tickets;   // same order & size as kernel
};


// Declare the system call
int getprocs(struct uproc *table, int max);

#endif
