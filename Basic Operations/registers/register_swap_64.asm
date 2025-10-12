; Register manipulation - swapping without temp variable
section .text
    global _start

_start:
    mov rax, 0x123456789ABCDEF0
    mov rbx, 0xFEDCBA9876543210
    
    ; Swap using XOR trick
    xor rax, rbx        ; rax = rax ^ rbx
    xor rbx, rax        ; rbx = rbx ^ (rax ^ rbx) = rax
    xor rax, rbx        ; rax = (rax ^ rbx) ^ rax = rbx
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall