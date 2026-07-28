; data_repr.asm
; Demonstrates bytes, words, doublewords, ASCII, binary, two's complement
; and little-endian storage using Linux x86-64 NASM.

%macro print 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

section .data
    title db "=== Data Representation Toolkit ===", 10
    title_len equ $ - title

    byte_line db "Bytes: 41h 42h 43h -> ASCII: "
    byte_line_len equ $ - byte_line
    ascii_bytes db 0x41, 0x42, 0x43, 10          ; A B C

    word_line db "Word 0x1234 appears in memory as: 34 12", 10
    word_line_len equ $ - word_line
    stored_word dw 0x1234

    dword_line db "Doubleword 0x12345678 appears as: 78 56 34 12", 10
    dword_line_len equ $ - dword_line
    stored_dword dd 0x12345678

    binary_line db "Binary 11001010b equals hexadecimal 0xCA", 10
    binary_line_len equ $ - binary_line
    binary_value db 11001010b

    twos_line db "Two's complement: -5 in 8-bit form is FBh", 10
    twos_line_len equ $ - twos_line
    negative_five db -5

    note db "Use GDB: x/16xb &ascii_bytes  to inspect the stored bytes.", 10
    note_len equ $ - note

section .text
    global _start

_start:
    print title, title_len
    print byte_line, byte_line_len
    print ascii_bytes, 4
    print word_line, word_line_len
    print dword_line, dword_line_len
    print binary_line, binary_line_len
    print twos_line, twos_line_len
    print note, note_len

    mov rax, 60
    xor rdi, rdi
    syscall
