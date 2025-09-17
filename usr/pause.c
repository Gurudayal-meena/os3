#include "types.h"
#include "stat.h"
#include "user.h"

int
main(int argc, char *argv[])
{
  int i, ticks;

  // Check if the user provided a command-line argument
  if(argc < 2){
    printf(2, "Usage: pause <seconds>\n");
    exit();
  }

  // Validate that the argument is a valid number
  for(i = 0; argv[1][i] != '\0'; i++){
    if(argv[1][i] < '0' || argv[1][i] > '9'){
      printf(2, "pause: invalid argument, please provide a number of seconds\n");
      exit();
    }
  }

  // Convert the argument from a string to an integer
  ticks = atoi(argv[1])*10;

  // Call the sleep system call
  sleep(ticks);

  // Exit the program
  exit();
}