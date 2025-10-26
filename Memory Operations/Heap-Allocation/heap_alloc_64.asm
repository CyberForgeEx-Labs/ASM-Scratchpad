; Heap allocation using brk syscall
section .data
    size dq 1024        ; allocate 1KB

section .text
    global _start

_start:
    ; Get current program break
    mov rax, 12         ; sys_brk
    xor rdi, rdi        ; NULL to get current break
    syscall
    mov r12, rax        ; save current break
    
    ; Allocate memory
    add rax, [size]     ; add 1024 bytes
    mov rdi, rax
    mov rax, 12         ; sys_brk
    syscall
    
    ; rax now contains new break address
    ; Memory from r12 to rax is allocated
    
    ; Use the memory
    mov rcx, r12        ; pointer to allocated memory
    mov byte [rcx], 0x41  ; write 'A'
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall