# Assembly Toolkit

A student-friendly NASM assembly toolkit for demonstrating digital representation and low-level control structures on Linux x86-64.

## Repository contents

- `Task1-Representation/` — hello-world, data representation program, build script, screenshots and technical note.
- `Task4-ControlStructures/` — if-else, while, do-while, for-loop, switch-case and menu examples.
- `docs/` — general tutorial, presentation slides and screenshot evidence.

## Quick setup

Install the required tools on Ubuntu/Debian or WSL:

```bash
sudo apt update
sudo apt install nasm build-essential gdb binutils make
```

Build Task 1:

```bash
cd Task1-Representation
make
./hello
./data_repr
```

Run Task 4 examples:

```bash
cd ../Task4-ControlStructures
nasm -f elf64 if_else.asm -o if_else.o && ld if_else.o -o if_else && ./if_else
nasm -f elf64 menu.asm -o menu.o && ld menu.o -o menu && ./menu
```

## Version control commands used

```bash
git init
git add .
git commit -m "Initial assembly toolkit submission"
```

## Notes for students

The programs use Linux system calls directly, so they do not require the C standard library. The source files are intentionally short and commented so first-year students can trace registers, labels, jumps and memory values.
