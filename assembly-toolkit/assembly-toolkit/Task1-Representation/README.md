# Task 1: Assembly Environment and Digital Representation Toolkit

## Aim

This task helps first-year students understand how the CPU stores and reads numbers and characters in registers and memory.

## Requirements

```bash
sudo apt update
sudo apt install nasm make binutils gdb
```

## Build and run

```bash
make
./hello
./data_repr
```

## Files

| File | Purpose |
|---|---|
| `hello.asm` | Basic hello-world assembly program using Linux syscalls. |
| `data_repr.asm` | Shows bytes, words, doublewords, ASCII, binary, two's complement and little-endian concepts. |
| `Makefile` | Automates assembling and linking. |
| `technical_note.md` | Two-page student technical note. |
| `screenshots/` | Evidence of program output, GDB memory view and objdump layout. |

## Memory inspection commands

```bash
nasm -f elf64 data_repr.asm -o data_repr.o
ld data_repr.o -o data_repr
gdb ./data_repr
(gdb) break _start
(gdb) run
(gdb) x/16xb &ascii_bytes
(gdb) x/8xb &stored_word
```

## Objdump evidence

```bash
objdump -h data_repr
objdump -t data_repr | grep stored
```

## Expected output screenshots

- `screenshots/hello_output.png`
- `screenshots/data_repr_output.png`
- `screenshots/gdb_memory_view.png`
- `screenshots/objdump_layout.png`
