# Tutorial: Compiling, Linking and Running NASM Programs

## 1. Install tools

On Ubuntu, Debian or WSL, install NASM, GNU binutils, make and GDB:

```bash
sudo apt update
sudo apt install nasm build-essential gdb binutils make
```

## 2. Compile one program manually

NASM translates the assembly source file into an object file:

```bash
nasm -f elf64 hello.asm -o hello.o
```

The `-f elf64` option tells NASM to create a 64-bit ELF object file for Linux.

## 3. Link the object file

The linker combines the object file into an executable:

```bash
ld hello.o -o hello
```

The output program can now be started from the terminal.

## 4. Run the program

```bash
./hello
```

Expected output:

```text
Hello, Assembly Toolkit!
```

## 5. Build using the Makefile

Inside `Task1-Representation`, run:

```bash
make
make run
make clean
```

`make` saves time because it remembers the rules for assembling and linking.

## 6. Inspect memory using GDB

```bash
gdb ./data_repr
(gdb) break _start
(gdb) run
(gdb) x/16xb &ascii_bytes
(gdb) x/8xb &stored_word
(gdb) quit
```

The `x/16xb` command means examine 16 values in hexadecimal byte format.

## 7. Inspect sections using objdump

```bash
objdump -h data_repr
objdump -t data_repr | grep stored
```

`objdump -h` shows sections such as `.text`, `.data` and `.bss`. `objdump -t` shows symbols and addresses.

## 8. Branching and looping rule

Assembly does not have high-level `if`, `while`, `for` or `switch` keywords. Instead, it uses labels, comparisons and jumps. A jump changes the instruction pointer so execution continues from another location.
