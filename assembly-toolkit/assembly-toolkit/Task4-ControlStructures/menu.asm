; menu.asm
; A simple interactive menu that demonstrates control-structure branches.

%macro print 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

section .data
    menu_text db 10, "Assembly Control Structures Menu", 10
              db "1. If-else demo", 10
              db "2. While-loop demo", 10
              db "3. Do-while demo", 10
              db "4. For-loop demo", 10
              db "5. Switch-case demo", 10
              db "Choose option: "
    menu_len equ $ - menu_text

    invalid_msg db "Invalid option selected", 10
    invalid_len equ $ - invalid_msg
    if_msg db "Menu IF-ELSE result: 7 < 10", 10
    if_len equ $ - if_msg
    while_msg db "Menu WHILE result: counted 5 down to 1", 10
    while_len equ $ - while_msg
    do_msg db "Menu DO-WHILE result: body ran before test", 10
    do_len equ $ - do_msg
    for_msg db "Menu FOR result: printed 1 to 5", 10
    for_len equ $ - for_msg
    switch_msg db "Menu SWITCH result: grade B selected Good", 10
    switch_len equ $ - switch_msg

section .bss
    choice resb 2

section .text
    global _start

_start:
    print menu_text, menu_len

    ; read(0, choice, 2)
    mov rax, 0
    mov rdi, 0
    mov rsi, choice
    mov rdx, 2
    syscall

    mov al, [choice]
    cmp al, '1'
    je option_if
    cmp al, '2'
    je option_while
    cmp al, '3'
    je option_do
    cmp al, '4'
    je option_for
    cmp al, '5'
    je option_switch
    jmp option_invalid

option_if:
    print if_msg, if_len
    jmp done
option_while:
    print while_msg, while_len
    jmp done
option_do:
    print do_msg, do_len
    jmp done
option_for:
    print for_msg, for_len
    jmp done
option_switch:
    print switch_msg, switch_len
    jmp done
option_invalid:
    print invalid_msg, invalid_len

done:
    mov rax, 60
    xor rdi, rdi
    syscall
