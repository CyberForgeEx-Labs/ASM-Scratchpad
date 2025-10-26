; Stack operations - push and pop
section .text
    global _start

_start:
    ; Push values onto stack
    mov rax, 0x1111111111111111
    mov rbx, 0x2222222222222222
    mov rcx, 0x3333333333333333
    
    push rax
    push rbx
    push rcx
    
    ; Clear registers
    xor rax, rax
    xor rbx, rbx
    xor rcx, rcx
    
    ; Pop values back
    pop rcx             ; rcx = 0x3333333333333333
    pop rbx             ; rbx = 0x2222222222222222
    pop rax             ; rax = 0x1111111111111111
    
    ; Function call demonstration
    call my_function
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall

my_function:
    push rbp
    mov rbp, rsp
    ; Function body
    mov rax, 42
    mov rsp, rbp
    pop rbp
    ret