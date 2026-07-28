; hello.asm
; Task 1: basic NASM hello-world program for Linux x86-64.
; Assemble: nasm -f elf64 hello.asm -o hello.o
; Link:     ld hello.o -o hello
; Run:      ./hello

section .data
    message db "Hello, Assembly Toolkit!", 10
    message_len equ $ - message

section .text
    global _start

_start:
    ; write(1, message, message_len)
    mov rax, 1          ; syscall number for sys_write
    mov rdi, 1          ; file descriptor 1 = stdout
    mov rsi, message    ; address of text to print
    mov rdx, message_len
    syscall

    ; exit(0)
    mov rax, 60         ; syscall number for sys_exit
    xor rdi, rdi        ; status 0
    syscall
