#ifndef PSTAT_H
#define PSTAT_H

#include "param.h"

// Process information structure for sys_getpinfo
struct pstat {
    int inuse[NPROC];       // 1 if process slot is in use, 0 otherwise
    int pid[NPROC];         // Process ID
    int tickets[NPROC];     // Number of lottery tickets
    int runticks[NPROC];    // Number of ticks process has run
    int boostleft[NPROC];   // Number of boosted ticks left
};

#endif // PSTAT_H
