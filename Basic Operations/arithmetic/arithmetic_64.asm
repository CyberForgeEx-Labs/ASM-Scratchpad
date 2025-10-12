; Arithmetic operations and flag
section .text
    global _start

_start:
    ; Addition
    mov rax, 1000
    mov rbx, 500
    add rax, rbx        ; rax = 1500
    
    ; Subtraction
    sub rax, 250        ; rax = 1250
    
    ; Multiplication
    mov rcx, 2
    imul rax, rcx       ; rax = 2500
    
    ; Division
    xor rdx, rdx        ; clear rdx for division
    mov rbx, 5
    div rbx             ; rax = 500, rdx = remainder
    
    ; Bitwise operations
    mov rax, 0xFFFF
    and rax, 0x0FFF     ; rax = 0x0FFF
    or rax, 0xF000      ; rax = 0xFFFF
    xor rax, 0xAAAA     ; rax = 0x5555
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall