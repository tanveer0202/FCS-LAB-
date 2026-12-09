#!/usr/bin/env bash
# Lab 9-10: Linux Process Management System Calls (fork, exec, wait)
set -e

mkdir -p ~/process_lab && cd ~/process_lab

cat << 'EOF' > fork_demo.c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD]  PID: %d | Parent PID (PPID): %d\n", getpid(), getppid());
    } else {
        printf("[PARENT] PID: %d | Spawned Child PID: %d\n", getpid(), pid);
    }
    return 0;
}
EOF

cat << 'EOF' > exec_demo.c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Replacing process image with 'ls -l'...\n");
        execlp("ls", "ls", "-l", NULL);
        perror("execlp failed");
        exit(EXIT_FAILURE);
    } else {
        printf("[PARENT] Child spawned. Waiting for child to finish...\n");
        wait(NULL);
    }
    return 0;
}
EOF

cat << 'EOF' > wait_demo.c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main() {
    int status;
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Working... sleeping for 1 second.\n");
        sleep(1);
        printf("[CHILD] Exiting with status code 42.\n");
        exit(42);
    } else {
        printf("[PARENT] Waiting for child (PID: %d) to complete...\n", pid);
        pid_t terminated_child = wait(&status);
        if (WIFEXITED(status)) {
            printf("[PARENT] Child PID %d finished normally with exit code: %d\n",
                   terminated_child, WEXITSTATUS(status));
        }
    }
    return 0;
}
EOF

gcc -Wall fork_demo.c -o fork_demo && ./fork_demo
gcc -Wall exec_demo.c -o exec_demo && ./exec_demo
gcc -Wall wait_demo.c -o wait_demo && ./wait_demo
