; switch_case.asm
; Pseudocode:
; SWITCH grade:
;     CASE 'A': print Excellent
;     CASE 'B': print Good
;     CASE 'C': print Fair
;     DEFAULT: print Needs review

%macro print 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

section .data
    grade db 'B'
    a_msg db "SWITCH: grade A -> Excellent", 10
    a_len equ $ - a_msg
    b_msg db "SWITCH: grade B -> Good", 10
    b_len equ $ - b_msg
    c_msg db "SWITCH: grade C -> Fair", 10
    c_len equ $ - c_msg
    d_msg db "SWITCH: unknown grade -> Needs review", 10
    d_len equ $ - d_msg

section .text
    global _start

_start:
    mov al, [grade]
    cmp al, 'A'
    je case_a
    cmp al, 'B'
    je case_b
    cmp al, 'C'
    je case_c
    jmp default_case

case_a:
    print a_msg, a_len
    jmp end_switch
case_b:
    print b_msg, b_len
    jmp end_switch
case_c:
    print c_msg, c_len
    jmp end_switch
default_case:
    print d_msg, d_len

end_switch:
    mov rax, 60
    xor rdi, rdi
    syscall
