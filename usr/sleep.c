#include "types.h"
#include "stat.h"
#include "user.h"

int main(int argc, char *argv[]) {
    if(argc < 2){
        printf(1, "Usage: sleep seconds\n");
        exit();
    }
    sleep(atoi(argv[1]));
    exit();
}
