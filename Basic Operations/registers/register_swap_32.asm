; Register manipulation - swapping without temp variable

section .text
    global _start

_start:
    mov eax, 0x12345678
    mov ebx, 0x9ABCDEF0
    
    ; Swap using XOR trick
    xor eax, ebx        ; eax = eax ^ ebx
    xor ebx, eax        ; ebx = ebx ^ (eax ^ ebx) = eax
    xor eax, ebx        ; eax = (eax ^ ebx) ^ eax = ebx
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80