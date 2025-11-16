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
    mov rax, 60
    xor rdi, rdi
    syscall

vulnerable_function:
    push rbp
    mov rbp, rsp
    sub rsp, 32         ; local buffer
    
    ; Read input
    mov rax, 0
    xor rdi, rdi
    lea rsi, [rbp-32]
    mov rdx, 200        ; overflow!
    syscall
    
    leave
    ret

; Useful ROP gadgets (find with ROPgadget tool):
; pop_rdi_ret:    pop rdi; ret
; pop_rsi_ret:    pop rsi; ret
; pop_rdx_ret:    pop rdx; ret
; pop_rax_ret:    pop rax; ret
; syscall_ret:    syscall; ret

; Example ROP chain to call execve:
; [padding]
; [pop_rax_ret]   <- return here
; [59]            <- rax = 59 (execve)
; [pop_rdi_ret]
; [addr of /bin/sh]
; [pop_rsi_ret]
; [0]             <- argv
; [pop_rdx_ret]
; [0]             <- envp
; [syscall_ret]   <- trigger syscall