#include "types.h"
#include "defs.h"
#include "param.h"
#include "memlayout.h"
#include "mmu.h"
#include "arm.h"
#include "proc.h"
#include "spinlock.h"
#include "pstat.h"

#define RAND_MAX 0x7fffffff
#define BOOST_TICKS 5

uint rseed = 1; // global seed for rand

// Linear congruential random generator
uint rand(void) {
    return rseed = (rseed * 1103515245 + 12345) & RAND_MAX;
}

struct {
    struct spinlock lock;
    struct proc proc[NPROC];
} ptable;

static struct proc *initproc;
struct proc *proc;
int nextpid = 1;

extern void forkret(void);
extern void trapret(void);
static void wakeup1(void *chan);

static unsigned long randstate = 1;
static uint randomgen(void);
static struct proc *hold_lottery(int total_tickets);

// Initialize process table lock
void pinit(void) {
    initlock(&ptable.lock, "ptable");
}

// ---------------- Process Allocation ----------------

static struct proc* allocproc(void) {
    struct proc *p;
    char *sp;

    acquire(&ptable.lock);
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
        if(p->state == UNUSED)
            goto found;
    release(&ptable.lock);
    return 0;

found:
    p->state = EMBRYO;
    p->pid = nextpid++;

    // Lottery scheduler fields
    p->tickets = 1;
    p->runticks = 0;
    p->boostleft = 0;

    release(&ptable.lock);

    if((p->kstack = alloc_page()) == 0){
        p->state = UNUSED;
        return 0;
    }

    sp = p->kstack + KSTACKSIZE;
    sp -= sizeof(*p->tf);
    p->tf = (struct trapframe*)sp;

    sp -= 4;
    *(uint*)sp = (uint)trapret;

    sp -= 4;
    *(uint*)sp = (uint)p->kstack + KSTACKSIZE;

    sp -= sizeof(*p->context);
    p->context = (struct context*)sp;
    memset(p->context, 0, sizeof(*p->context));
    p->context->lr = (uint)forkret + 4;

    return p;
}

// ---------------- User Initialization ----------------

void userinit(void) {
    struct proc *p;
    extern char _binary_initcode_start[], _binary_initcode_size[];

    p = allocproc();
    initproc = p;

    if((p->pgdir = kpt_alloc()) == 0)
        panic("userinit: out of memory");

    inituvm(p->pgdir, _binary_initcode_start, (int)_binary_initcode_size);
    p->sz = PTE_SZ;
    memset(p->tf, 0, sizeof(*p->tf));

    p->tf->r14_svc = (uint)0;
    p->tf->spsr = spsr_usr();
    p->tf->sp_usr = PTE_SZ;
    p->tf->lr_usr = 0;
    p->tf->pc = 0;

    safestrcpy(p->name, "initcode", sizeof(p->name));
    p->cwd = namei("/");
    p->state = RUNNABLE;
}

// ---------------- Memory Management ----------------

int growproc(int n) {
    uint sz = proc->sz;
    if(n > 0){
        if((sz = allocuvm(proc->pgdir, sz, sz+n)) == 0) return -1;
    } else if(n < 0){
        if((sz = deallocuvm(proc->pgdir, sz, sz+n)) == 0) return -1;
    }
    proc->sz = sz;
    switchuvm(proc);
    return 0;
}

// ---------------- Fork / Exit / Wait ----------------

int fork(void) {
    int i, pid;
    struct proc *np;

    if((np = allocproc()) == 0) return -1;

    if((np->pgdir = copyuvm(proc->pgdir, proc->sz)) == 0){
        free_page(np->kstack);
        np->kstack = 0;
        np->state = UNUSED;
        return -1;
    }

    np->sz = proc->sz;
    np->parent = proc;
    *np->tf = *proc->tf;
    np->tickets = proc->tickets;
    np->runticks = 0;
    np->boostleft = 0;
    np->tf->r0 = 0;

    for(i = 0; i < NOFILE; i++)
        if(proc->ofile[i])
            np->ofile[i] = filedup(proc->ofile[i]);
    np->cwd = idup(proc->cwd);

    pid = np->pid;
    np->state = RUNNABLE;
    safestrcpy(np->name, proc->name, sizeof(proc->name));
    return pid;
}

void exit(void) {
    struct proc *p;
    int fd;

    if(proc == initproc) panic("init exiting");

    for(fd = 0; fd < NOFILE; fd++)
        if(proc->ofile[fd]){
            fileclose(proc->ofile[fd]);
            proc->ofile[fd] = 0;
        }

    iput(proc->cwd);
    proc->cwd = 0;

    acquire(&ptable.lock);
    wakeup1(proc->parent);

    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
        if(p->parent == proc){
            p->parent = initproc;
            if(p->state == ZOMBIE)
                wakeup1(initproc);
        }
    }

    proc->state = ZOMBIE;
    sched();
    panic("zombie exit");
}

int wait(void) {
    struct proc *p;
    int havekids, pid;

    acquire(&ptable.lock);
    for(;;){
        havekids = 0;
        for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
            if(p->parent != proc) continue;
            havekids = 1;
            if(p->state == ZOMBIE){
                pid = p->pid;
                free_page(p->kstack);
                p->kstack = 0;
                freevm(p->pgdir);
                p->state = UNUSED;
                p->pid = 0;
                p->parent = 0;
                p->name[0] = 0;
                p->killed = 0;
                release(&ptable.lock);
                return pid;
            }
        }
        if(!havekids || proc->killed){
            release(&ptable.lock);
            return -1;
        }
        sleep(proc, &ptable.lock);
    }
}

// ---------------- Lottery Scheduler ----------------

static uint randomgen(void) {
    randstate = randstate * 1664525 + 1013904223;
    return randstate;
}

static struct proc *hold_lottery(int total_tickets){
    if(total_tickets <= 0) return 0;

    int winning_ticket = randomgen() % total_tickets;
    int cumulative = 0;
    struct proc *p;

    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
        if(p->state != RUNNABLE) continue;
        int eff = p->tickets;
        if(p->boostleft > 0) eff *= 2;
        cumulative += eff;
        if(cumulative > winning_ticket) return p;
    }
    return 0;
}

void scheduler(void) {
    struct proc *p;

    for(;;){
        sti();
        acquire(&ptable.lock);

        int total_tickets = 0;
        for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
            if(p->state != RUNNABLE) continue;
            int eff = p->tickets;
            if(p->boostleft > 0) eff *= 2;
            total_tickets += eff;
        }

        if(total_tickets > 0){
            struct proc *winner = hold_lottery(total_tickets);

            if(winner){
                proc = winner;
                switchuvm(winner);
                winner->state = RUNNING;

                winner->runticks++;

                swtch(&cpu->scheduler, winner->context);
                switchuvm(winner);

                proc = 0;
            }

            for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
                if(p->state == RUNNABLE && p->boostleft > 0)
                    p->boostleft--;
        }

        release(&ptable.lock);
    }
}

// ---------------- Scheduler Helpers ----------------

void sched(void) {
    int intena;

    if(!holding(&ptable.lock)) panic("sched ptable.lock");
    if(cpu->ncli != 1) panic("sched locks");
    if(proc->state == RUNNING) panic("sched running");
    if(int_enabled()) panic("sched interruptible");

    intena = cpu->intena;
    swtch(&proc->context, cpu->scheduler);
    cpu->intena = intena;
}

void yield(void) {
    acquire(&ptable.lock);
    proc->state = RUNNABLE;
    sched();
    release(&ptable.lock);
}

void forkret(void) {
    static int first = 1;
    release(&ptable.lock);
    if(first){
        first = 0;
        initlog();
    }
}

void sleep(void *chan, struct spinlock *lk) {
    if(proc == 0) panic("sleep");
    if(lk == 0) panic("sleep without lk");

    if(lk != &ptable.lock){
        acquire(&ptable.lock);
        release(lk);
    }

    proc->chan = chan;
    proc->state = SLEEPING;
    sched();
    proc->chan = 0;

    if(lk != &ptable.lock){
        release(&ptable.lock);
        acquire(lk);
    }
}

static void
wakeup1(void *chan)
{
    struct proc *p;

    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
        if(p->state == SLEEPING && p->chan == chan)
            p->state = RUNNABLE;
}


void wakeup(void *chan) {
    acquire(&ptable.lock);
    wakeup1(chan);
    release(&ptable.lock);
}

// ---------------- Syscalls ----------------


int sys_srand(void){
    uint seed;
    if(argint(0, (int*)&seed) < 0) return -1;
    rseed = seed;
    return 0;
}

int sys_getpinfo(void){
    struct pstat *ps;
    if(argptr(0, (void*)&ps, sizeof(*ps)) < 0) return -1;

    struct proc *p;
    acquire(&ptable.lock);
    for(int i=0; i<NPROC; i++){
        p = &ptable.proc[i];
        ps->inuse[i] = (p->state != UNUSED);
        ps->pid[i] = p->pid;
        ps->tickets[i] = p->tickets;
        ps->runticks[i] = p->runticks;
        ps->boostleft[i] = p->boostleft;
    }
    release(&ptable.lock);
    return 0;
}
void procdump(void) {
  // For now, just do nothing (or print processes if you want debugging)
}
// Kill the process with the given pid.
// Process will die on return to user space.
int kill(int pid) {
  struct proc *p;

  acquire(&ptable.lock);
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
    if(p->pid == pid){
      p->killed = 1;
      // Wake process from sleep if necessary.
      if(p->state == SLEEPING){
        p->state = RUNNABLE;
      }
      release(&ptable.lock);
      return 0;   // ✅ success
    }
  }
  release(&ptable.lock);
  return -1;      // ✅ not found
}

int getprocinfo(struct pstat *ps) {
  acquire(&ptable.lock);
  for(int i = 0; i < NPROC; i++){
    ps->inuse[i] = (ptable.proc[i].state != UNUSED);
    ps->pid[i]   = ptable.proc[i].pid;
    ps->tickets[i] = ptable.proc[i].tickets;
    ps->runticks[i] = ptable.proc[i].runticks;
  }
  release(&ptable.lock);
  return 0;
}
