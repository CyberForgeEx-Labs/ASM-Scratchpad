; ROP chain example setup
section .data
    binsh db '/bin/sh', 0

section .bss
    buffer resb 64

section .text
    global _start

_start:
    call vulnerable_function
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80

vulnerable_function:
    push ebp
    mov ebp, esp
    sub esp, 32         ; local buffer
    
    ; Read input
    mov eax, 3
    xor ebx, ebx
    lea ecx, [ebp-32]
    mov edx, 200        ; overflow!
    int 0x80
    
    leave
    ret

; Useful ROP gadgets (find with ROPgadget tool):
; pop_eax_ret:    pop eax; ret
; pop_ebx_ret:    pop ebx; ret
; pop_ecx_ret:    pop ecx; ret
; pop_edx_ret:    pop edx; ret
; int_0x80:       int 0x80

; Example ROP chain to call execve:
; [padding]
; [pop_eax_ret]   <- return here
; [11]            <- eax = 11 (execve)
; [pop_ebx_ret]
; [addr of /bin/sh]
; [pop_ecx_ret]
; [0]             <- argv
; [pop_edx_ret]
; [0]             <- envp
; [int_0x80]      <- trigger syscall