; if_else.asm
; High-level idea:
; IF number >= 10 THEN print greater/equal ELSE print less.

%macro print 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

section .data
    number dq 7
    less_msg db "IF-ELSE: number 7 is less than 10", 10
    less_len equ $ - less_msg
    ge_msg db "IF-ELSE: number is greater than or equal to 10", 10
    ge_len equ $ - ge_msg

section .text
    global _start

_start:
    mov rax, [number]
    cmp rax, 10
    jl less_branch

ge_branch:
    print ge_msg, ge_len
    jmp done

less_branch:
    print less_msg, less_len

done:
    mov rax, 60
    xor rdi, rdi
    syscall
