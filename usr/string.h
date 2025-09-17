#ifndef XV6_STRING_H
#define XV6_STRING_H

#include "types.h"

// memory functions
void *memset(void *dst, int c, uint n);
int memcmp(const void *s1, const void *s2, uint n);
void *memmove(void *dst, const void *src, int n);
void *memcpy(void *dst, const void *src, uint n);

// string functions
int strncmp(const char *s1, const char *s2, uint n);
char *strncpy(char *s, const char *t, int n);
int strlen(const char *s);
int strcmp(const char *s1, const char *s2);
char *strcpy(char *s, const char *t);
char *strchr(const char *s, char c);   // ✅ add this

#endif
