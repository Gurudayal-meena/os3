#ifndef PROC_INCLUDE_
#define PROC_INCLUDE_
#include "pstat.h"
#include "param.h"
#include "mmu.h"
#include "types.h"


// Per-CPU state
struct cpu {
    uchar           id;             // index into cpus[] below
    struct context* scheduler;      // swtch() here to enter scheduler
    volatile uint   started;        // Has the CPU started?

    int             ncli;           // Depth of pushcli nesting.
    int             intena;         // Were interrupts enabled before pushcli?

    struct cpu*     cpu;            // CPU-local pointer
    struct proc*    proc;           // Currently-running process
};

extern struct cpu cpus[NCPU];
extern int ncpu;

extern struct cpu* cpu;
extern struct proc* proc;

// Saved registers for kernel context switches
struct context {
    uint r4;
    uint r5;
    uint r6;
    uint r7;
    uint r8;
    uint r9;
    uint r10;
    uint r11;
    uint r12;
    uint lr;
};

// Process states
enum procstate { UNUSED, EMBRYO, SLEEPING, RUNNABLE, RUNNING, ZOMBIE };

// Per-process state
struct proc {
    uint            sz;             // Size of process memory (bytes)
    pde_t*          pgdir;          // Page table
    char*           kstack;         // Bottom of kernel stack for this process
    enum procstate  state;          // Process state
    volatile int    pid;            // Process ID
    struct proc*    parent;         // Parent process
    struct trapframe* tf;           // Trap frame for current syscall
    struct context* context;        // swtch() here to run process
    void*           chan;           // Sleeping on chan
    int             killed;         // If non-zero, process has been killed
    struct file*    ofile[NOFILE];  // Open files
    struct inode*   cwd;            // Current directory
    char            name[16];       // Process name (debugging)
    int             syscall_count;  // Number of syscalls executed

    // Lottery scheduler fields
    int tickets;       // Number of lottery tickets
    int boost_count;   // How many future lotteries this proc is boosted
    int runticks;      // Total timer ticks process has run
    int boostleft;     // Boosted ticks left
    int sleep_start_ticks;  // Ticks when this proc started sleeping
    int wakeup_tick;        // Tick when it should be woken
    int sleeping_for_ticks; // Flag: 1 if sleeping via sys_sleep(n)
    uint sleep_start;       // Tick when process started sleeping
    uint sleep_until;       // Tick when process should wake up
    int sleepticks;         // Total ticks slept
};



// Get process info (syscall wrapper)
int getprocinfo(struct pstat *pstat_table);

#endif // PROC_INCLUDE_
