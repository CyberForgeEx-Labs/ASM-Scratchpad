; Execute /bin/sh
section .text
    global _start

_start:
    ; execve("/bin/sh", ["/bin/sh", NULL], NULL)
    xor rax, rax
    push rax            ; NULL terminator
    
    ; Push "/bin/sh" onto stack (8 bytes)
    mov rbx, 0x68732f6e69622f  ; "hs/nib/" (TEXT to HEX)
    push rbx
    
    mov rdi, rsp        ; filename = "/bin/sh"
    
    push rax            ; NULL for argv
    push rdi            ; argv[0] = "/bin/sh"
    mov rsi, rsp        ; argv
    
    xor rdx, rdx        ; envp = NULL
    
    mov al, 59          ; sys_execve
    syscall
    
    ; If execve fails
    mov rax, 60
    xor rdi, rdi
    syscall