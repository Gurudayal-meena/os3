#ifndef TRAP_H
#define TRAP_H

#include "arm.h"   // provides struct trapframe

// Exception handlers
void swi_handler(struct trapframe *tf);
void irq_handler(struct trapframe *r, int irq_num);
void dabort_handler(struct trapframe *tf);
void iabort_handler(struct trapframe *tf);

#endif
