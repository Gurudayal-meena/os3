#include "types.h"
#include "stat.h"
#include "user.h"

int main(void) {
    int ticks = uptime();   // call xv6's uptime syscall
    printf(1, "System uptime: %d ticks\n", ticks);
    exit();
}
