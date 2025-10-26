; Heap allocation using break syscall
section .data
    size dd 1024        ; allocate 1KB

section .text
    global _start

_start:
    ; Get current program break
    mov eax, 45         ; sys_brk
    xor ebx, ebx        ; NULL to get current break
    int 0x80
    mov edi, eax        ; save current break
    
    ; Allocate memory
    add eax, [size]     ; add 1024 bytes
    mov ebx, eax
    mov eax, 45         ; sys_brk
    int 0x80
    
    ; eax now contains new break address
    ; Memory from edi to eax is allocated
    
    ; Use the memory
    mov ecx, edi        ; pointer to allocated memory
    mov byte [ecx], 0x41  ; write 'A'
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80