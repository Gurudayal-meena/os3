#include "types.h"
#include "user.h"

int main(int argc, char *argv[]) {
    if(argc != 3) {
        printf(2, "Usage: settickets <pid> <tickets>\n");
        exit();
    }

    int pid = atoi(argv[1]);
    int tickets = atoi(argv[2]);

    if(tickets <= 0) {
        printf(2, "Error: Number of tickets must be positive\n");
        exit();
    }

    if(settickets(pid, tickets) < 0) {
        printf(2, "Failed to set tickets for PID %d\n", pid);
        exit();
    }

    printf(1, "Successfully set %d tickets for PID %d\n", tickets, pid);
    exit();
}
