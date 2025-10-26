; Stack operations - push/pop
section .text
    global _start

_start:
    ; Push values onto stack
    mov eax, 0x11111111
    mov ebx, 0x22222222
    mov ecx, 0x33333333
    
    push eax
    push ebx
    push ecx
    
    ; Clear registers
    xor eax, eax
    xor ebx, ebx
    xor ecx, ecx
    
    ; Pop values back
    pop ecx             ; ecx = 0x33333333
    pop ebx             ; ebx = 0x22222222
    pop eax             ; eax = 0x11111111
    
    ; Function call demonstration
    call my_function
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80

my_function:
    push ebp
    mov ebp, esp
    ; Function body
    mov eax, 42
    mov esp, ebp
    pop ebp
    ret