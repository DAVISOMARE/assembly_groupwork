; for_loop.asm
; Pseudocode:
; FOR i = 1 TO 5:
;     print i

%macro print 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

section .data
    i db 1
    label db "FOR i = "
    label_len equ $ - label
    digit db '0'
    newline db 10

section .text
    global _start

_start:
for_test:
    mov al, [i]
    cmp al, 5
    jg for_done

    add al, '0'
    mov [digit], al
    print label, label_len
    print digit, 1
    print newline, 1

    inc byte [i]
    jmp for_test

for_done:
    mov rax, 60
    xor rdi, rdi
    syscall
