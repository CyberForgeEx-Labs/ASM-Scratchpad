; Execute /bin/sh
section .data
    shell db '/bin/sh', 0

section .text
    global _start

_start:
    ; execve("/bin/sh", ["/bin/sh", NULL], NULL)
    xor eax, eax
    push eax            ; NULL terminator for envp
    push eax            ; NULL terminator for argv
    
    push shell          ; argv[0] = "/bin/sh"
    
    mov ebx, shell      ; filename
    mov ecx, esp        ; argv
    xor edx, edx        ; envp = NULL
    
    mov al, 11          ; sys_execve
    int 0x80
    
    ; If execve fails
    mov eax, 1
    xor ebx, ebx
    int 0x80