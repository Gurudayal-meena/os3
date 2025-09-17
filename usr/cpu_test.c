#include "types.h"
#include "user.h"

void spin(int n) {
  volatile int i=0;
  for(i=0;i<n*1000000;i++) i = i+1;
}

int main(int argc, char *argv[]){
  int pid;
  if((pid = fork()) == 0){
    // child 1: busy work
    for(int i=0;i<50;i++) spin(1);
    exit();
  }
  if((pid = fork()) == 0){
    // child 2: busy work
    for(int i=0;i<50;i++) spin(1);
    exit();
  }
  wait();
  wait();
  exit();
}
