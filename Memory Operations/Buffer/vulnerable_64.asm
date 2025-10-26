; Vulnerable buffer overflow example
section .bss
    buffer resb 16      ; 16-byte buffer

section .data
    prompt db 'Enter data: ', 0
    prompt_len equ $ - prompt

section .text
    global _start

_start:
    ; Print prompt
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt
    mov rdx, prompt_len
    syscall
    
    ; Read input (NO LENGTH CHECK - VULNERABLE!)
    mov rax, 0          ; sys_read
    mov rdi, 0          ; stdin
    mov rsi, buffer     ; destination
    mov rdx, 128        ; reading MORE than buffer size!
    syscall
    
    ; This function can be overflowed
    call vulnerable_function
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall

vulnerable_function:
    push rbp
    mov rbp, rsp
    sub rsp, 16         ; local buffer
    
    ; Copy data (vulnerable to overflow)
    mov rsi, buffer
    lea rdi, [rbp-16]
    mov rcx, 128        ; copying too much!
    rep movsb
    
    leave
    ret