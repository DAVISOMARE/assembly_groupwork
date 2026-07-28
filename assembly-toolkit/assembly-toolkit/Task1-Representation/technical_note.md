# Technical Note: Data Representation in Assembly

## 1. Introduction

A computer does not directly understand the numbers, letters and symbols that people use every day. Internally, it stores everything as patterns of bits. A bit is a binary digit that can be either `0` or `1`. Groups of bits form larger storage units such as bytes, words, doublewords and quadwords. Assembly language is useful because it allows a student to see these values close to the way the processor handles them.

In this toolkit, `hello.asm` introduces the basic structure of a NASM program for Linux x86-64. The program places a message in the data section, loads registers with syscall arguments, prints the message and exits. This demonstrates that even simple output requires data, register movement and a system call.

## 2. Bytes, words and doublewords

A byte contains 8 bits. It can store values from `0` to `255` if treated as unsigned, or from `-128` to `127` if treated as signed two's complement. A word normally contains 16 bits, while a doubleword contains 32 bits. In NASM, common data declarations include:

```asm
db 0x41        ; define byte
dw 0x1234      ; define word
dd 0x12345678  ; define doubleword
```

The same bit pattern can have different meanings depending on interpretation. For example, hexadecimal `41h` can be treated as the decimal value `65`, but it can also represent the ASCII character `A`. Assembly helps students understand that data does not carry meaning by itself; the program and processor instructions decide how to interpret it.

## 3. ASCII representation

ASCII is a character encoding system that maps characters to numeric values. In `data_repr.asm`, the byte sequence `41h 42h 43h` is printed as `ABC`. The CPU only stores the byte values. The terminal interprets those values as printable characters. This idea is important in reverse engineering and digital forensics because investigators often inspect memory dumps and need to recognize when byte values represent text.

## 4. Binary and hexadecimal

Binary is the processor's natural representation, but long binary values are difficult for humans to read. Hexadecimal is commonly used because one hex digit represents exactly four bits. For example:

```text
11001010b = 0xCA
```

The binary form shows every bit clearly, while the hexadecimal form is shorter. Debuggers and disassemblers usually display memory values in hexadecimal because it is compact and aligns cleanly with bytes.

## 5. Two's complement

Two's complement is the most common method used by processors to represent negative signed integers. For 8-bit values, positive `5` is written as `00000101`. To represent `-5`, the bits are inverted and one is added, producing `11111011`, which is `FBh` in hexadecimal. The important point is that the stored bit pattern is still just a byte. Whether it means `251` or `-5` depends on whether the instruction treats it as unsigned or signed.

## 6. Little-endian storage

Modern x86-64 processors store multi-byte values in little-endian order. This means the least significant byte is stored first in memory. For example, the word `0x1234` appears in memory as:

```text
34 12
```

The doubleword `0x12345678` appears as:

```text
78 56 34 12
```

This often surprises beginners because the value is written normally in source code but displayed reversed in memory inspection tools. Understanding endianness is useful in exploit analysis, firmware inspection, binary patching and network protocol analysis.

## 7. Registers and memory

Registers are very small, fast storage locations inside the CPU. In Linux x86-64 syscall programming, registers such as `rax`, `rdi`, `rsi` and `rdx` are used to pass syscall numbers and arguments. Memory is larger but slower. Assembly programming requires the student to understand when a value is stored in memory and when it has been loaded into a register.

## 8. Conclusion

Data representation is a foundation for low-level computing. By using NASM, GDB and objdump, students can see how source declarations become bytes in memory and how the instruction pointer moves through executable code. This knowledge supports later topics such as operating systems, compiler design, cybersecurity, debugging and embedded systems.
