section .data
    message db "Hello world!", 10
    message_len equ $ - message
    
    error_msg db "Error writing to stdout!", 10
    error_len equ $ - error_msg

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, message
    mov rdx, message_len
    syscall

    cmp rax, 0
    jl error_handler
    je exit
    jmp exit

error_handler:
    mov rax, 1
    mov rdi, 2
    mov rsi, error_msg
    mov rdx, error_len
    syscall
    mov rax, 60
    mov rdi, 1
    syscall

exit:
    mov rax, 60
    xor rdi, rdi
    syscall
