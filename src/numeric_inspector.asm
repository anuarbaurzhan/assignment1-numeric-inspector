
; Assignment 1 - Numeric Data Inspector

section .data

    ; Basic data types
byte_value  db 0x2A
word_value  dw 0x1234
dword_value dd 0x12345678
qword_value dq 0x1122334455667788

; Numbers for calculations
first_number  dq 125
second_number dq 8
signed_number dq -37

; Constant
MULTIPLIER equ 3


section .bss

    byte_result  resq 1
    word_result  resq 1
    dword_result resq 1
    qword_result resq 1

    first_number_result  resq 1
    second_number_result resq 1

    addition_result        resq 1
    subtraction_result     resq 1
    multiplication_result  resq 1
    division_quotient      resq 1
    division_remainder     resq 1
    signed_addition_result resq 1
global main

section .text

global main

main:

    ; Load byte_value
    movzx rax, byte [byte_value]
    mov [byte_result], rax

    ; Load word_value
    movzx rbx, word [word_value]
    mov [word_result], rbx

    ; Load dword_value
    mov ecx, dword [dword_value]
    mov [dword_result], rcx

    ; Load qword_value
    mov rdx, [qword_value]
    mov [qword_result], rdx

    ; Load first_number and second_number
    mov r8, [first_number]
    mov [first_number_result], r8

    mov r9, [second_number]
    mov [second_number_result], r9

    ; Addition
    mov rax, [first_number]
    add rax, [second_number]
    mov [addition_result], rax

    ; Subtraction
    mov rax, [first_number]
    sub rax, [second_number]
    mov [subtraction_result], rax

    ; Multiplication
    mov rax, [first_number]
    imul rax, [second_number]
    mov [multiplication_result], rax

    ; Division
    mov rax, [first_number]
    xor rdx, rdx
    div qword [second_number]
    mov [division_quotient], rax
    mov [division_remainder], rdx

    ; Signed addition
    mov rax, [signed_number]
    add rax, [second_number]
    mov [signed_addition_result], rax

    xor rax, rax
    ret