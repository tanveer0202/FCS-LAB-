#!/usr/bin/env bash
# Lab 1-2: GCC Compilation, File Timestamps & Makefile Automation
set -e

mkdir -p ~/fcs_lab_1_2 && cd ~/fcs_lab_1_2

cat << 'EOF' > hello.c
#include <stdio.h>
int main() {
    printf("Hello, World!\n");
    return 0;
}
EOF

gcc -E hello.c -o hello.i
gcc -S hello.i -o hello.s
gcc -c hello.s -o hello.o
gcc hello.o -o hello
./hello

echo "hello g13b" > g13b.txt
touch -a -t 202601151030.00 g13b.txt
touch -m -t 202602201445.00 g13b.txt
stat g13b.txt

cat << 'EOF' > calc.h
int add(int, int);
int sub(int, int);
int mul(int, int);
EOF

cat << 'EOF' > add.c
#include "calc.h"
int add(int a, int b) { return a + b; }
EOF

cat << 'EOF' > sub.c
#include "calc.h"
int sub(int a, int b) { return a - b; }
EOF

cat << 'EOF' > mul.c
#include "calc.h"
int mul(int a, int b) { return a * b; }
EOF

cat << 'EOF' > main.c
#include <stdio.h>
#include "calc.h"
int main() {
    printf("Welcome to main\n");
    printf("Sum is %d\n", add(3, 4));
    printf("Sub is %d\n", sub(3, 2));
    printf("Mul is %d\n", mul(3, 2));
    return 0;
}
EOF

cat << 'EOF' > Makefile
test.exe: main.o add.o sub.o mul.o
	gcc -o test.exe main.o add.o sub.o mul.o
main.o: main.c calc.h
	gcc -c main.c
add.o: add.c calc.h
	gcc -c add.c
sub.o: sub.c calc.h
	gcc -c sub.c
mul.o: mul.c calc.h
	gcc -c mul.c
clean:
	rm -f *.o *.exe
EOF

make
./test.exe
make clean
