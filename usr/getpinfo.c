#include "types.h"
#include "user.h"
#include "pstat.h"

int main() {
    struct pstat ps;
    getpinfo(&ps);
    for(int i=0; i<NPROC; i++)
        if(ps.inuse[i])
            printf(1, "PID: %d, Tickets: %d, Runticks: %d\n", ps.pid[i], ps.tickets[i], ps.runticks[i]);
    exit();
}
