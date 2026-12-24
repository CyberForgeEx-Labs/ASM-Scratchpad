; FMT x64 VULN
section .data
    secret dq 0xDEADBEEFCAFEBABE
    fmt db 'User input: %s', 0xA, 0

section .bss
    buffer resb 256

section .text
    global _start
    extern printf
    extern fflush

_start:
    ; Read user input
    mov rax, 0          ; sys_read
    xor rdi, rdi        ; stdin
    mov rsi, buffer
    mov rdx, 255
    syscall
    
    ; VULNERABLE: User input used as format string
    mov rdi, buffer     ; first argument
    xor rax, rax        ; no vector registers
    call printf         ; printf(buffer) - DANGEROUS!
    
    ; Flush libc stdout before raw exit syscall (piped stdout is fully buffered)
    xor rdi, rdi        ; NULL = flush all streams
    call fflush
    
    ; Can leak 'secret' or write arbitrary memory with:
    ; Input: %p.%p.%p.%p to leak stack/register values
    ; Input: %n to write to memory
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall