; do_while.asm
; Pseudocode:
; counter = 1
; DO:
;     print counter
;     counter = counter + 1
; WHILE counter <= 3

%macro print 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

section .data
    counter db 1
    label db "DO-WHILE counter = "
    label_len equ $ - label
    digit db '0'
    newline db 10

section .text
    global _start

_start:
do_body:
    mov al, [counter]
    add al, '0'
    mov [digit], al
    print label, label_len
    print digit, 1
    print newline, 1

    inc byte [counter]
    mov al, [counter]
    cmp al, 3
    jle do_body

    mov rax, 60
    xor rdi, rdi
    syscall
