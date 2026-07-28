; while_loop.asm
; Pseudocode:
; counter = 5
; WHILE counter > 0:
;     print counter
;     counter = counter - 1

%macro print 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

section .data
    counter db 5
    label db "WHILE counter = "
    label_len equ $ - label
    digit db '0'
    newline db 10

section .text
    global _start

_start:
while_test:
    mov al, [counter]
    cmp al, 0
    jle while_done

    add al, '0'
    mov [digit], al
    print label, label_len
    print digit, 1
    print newline, 1

    dec byte [counter]
    jmp while_test

while_done:
    mov rax, 60
    xor rdi, rdi
    syscall
