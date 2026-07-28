# Task 4: Control Structures Translator for High-Level Logic

## Aim

This task shows how common high-level programming constructs are translated into assembly using labels, comparisons and jumps.

## Build pattern

Use this command pattern for each file:

```bash
nasm -f elf64 if_else.asm -o if_else.o
ld if_else.o -o if_else
./if_else
```

Replace `if_else` with `while_loop`, `do_while`, `for_loop`, `switch_case` or `menu`.

## Pseudocode summary

### If-else

```text
number = 7
if number >= 10:
    print "greater or equal"
else:
    print "less than 10"
```

### While loop

```text
counter = 5
while counter > 0:
    print counter
    counter = counter - 1
```

### Do-while loop

```text
counter = 1
do:
    print counter
    counter = counter + 1
while counter <= 3
```

### For loop

```text
for i = 1 to 5:
    print i
```

### Switch-case

```text
switch grade:
    case 'A': print "Excellent"
    case 'B': print "Good"
    case 'C': print "Fair"
    default:  print "Needs review"
```

## How the instruction pointer changes

The instruction pointer holds the address of the next instruction to execute. During straight-line code, it moves to the next instruction automatically. During branching, a comparison such as `cmp` sets CPU flags, then a jump instruction such as `je`, `jl`, `jg` or `jmp` changes the instruction pointer to the address of a label. Loops work by jumping back to an earlier label until the loop condition fails.

## Test cases

| Program | Test value | Expected branch/result |
|---|---:|---|
| `if_else.asm` | `number = 7` | Less-than branch runs. |
| `while_loop.asm` | `counter = 5` | Prints 5, 4, 3, 2, 1. |
| `do_while.asm` | `counter = 1` | Prints 1, 2, 3 and tests after each body execution. |
| `for_loop.asm` | `i = 1` to `5` | Prints 1, 2, 3, 4, 5. |
| `switch_case.asm` | `grade = 'B'` | Selects the `B` case and prints Good. |
| `menu.asm` | input `5` | Runs the switch-case menu branch. |

## Evidence included

Flowcharts are stored in `flowcharts/`. Output screenshots are stored in `screenshots/`.
