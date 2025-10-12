; Arithmetic operations and flags

section .text
    global _start

_start:
    ; Addition
    mov eax, 100
    mov ebx, 50
    add eax, ebx        ; eax = 150
    
    ; Subtraction
    sub eax, 25         ; eax = 125
    
    ; Multiplication
    mov ecx, 2
    imul eax, ecx       ; eax = 250
    
    ; Division
    xor edx, edx        ; clear edx for division
    mov ebx, 5
    div ebx             ; eax = 50, edx = remainder
    
    ; Bitwise operations
    mov eax, 0xFF
    and eax, 0x0F       ; eax = 0x0F
    or eax, 0xF0        ; eax = 0xFF
    xor eax, 0xAA       ; eax = 0x55
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80