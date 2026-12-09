#!/usr/bin/env bash
# Lab 11-13: Linux Memory Management Commands & System Calls (sbrk, malloc, mmap)
set -e

free -h
vmstat 1 2

mkdir -p ~/mem_lab && cd ~/mem_lab

cat << 'EOF' > sbrk_demo.c
#include <stdio.h>
#include <unistd.h>
#include <stdint.h>

int main() {
    void *current_brk = sbrk(0);
    printf("[START] Current Program Break: %p\n", current_brk);
    intptr_t increment = 131072;
    void *previous_brk = sbrk(increment);
    void *new_brk = sbrk(0);
    printf("[AFTER sbrk(+128KB)] Offset: %ld bytes\n", (char *)new_brk - (char *)previous_brk);
    sbrk(-increment);
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
EOF

cat << 'EOF' > malloc_threshold.c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>

int main() {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    void *small_ptr = malloc(10 * 1024);
    void *large_ptr = malloc(500 * 1024);
    printf("Small (<128KB, Heap/brk): %p\n", small_ptr);
    printf("Large (>=128KB, mmap)   : %p\n", large_ptr);
    free(small_ptr);
    free(large_ptr);
    return 0;
}
EOF

cat << 'EOF' > demand_paging.c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main() {
    size_t size = 100 * 1024 * 1024;
    char *buffer = (char *)malloc(size);
    if (!buffer) return 1;
    memset(buffer, 'A', size);
    printf("Mapped 100 MB via demand paging.\n");
    free(buffer);
    return 0;
}
EOF

cat << 'EOF' > paging_demo.c
#include <stdio.h>
#include <unistd.h>

int main() {
    long page_size = sysconf(_SC_PAGESIZE);
    long logical_addr = 5000;
    printf("Page Size: %ld | Logical %ld -> Page %ld, Offset %ld\n",
           page_size, logical_addr, logical_addr / page_size, logical_addr % page_size);
    return 0;
}
EOF

gcc -Wall sbrk_demo.c -o sbrk_demo && ./sbrk_demo
gcc -Wall malloc_threshold.c -o malloc_threshold && ./malloc_threshold
gcc -Wall demand_paging.c -o demand_paging && ./demand_paging
gcc -Wall paging_demo.c -o paging_demo && ./paging_demo
