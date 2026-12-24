; Format string vulnerability example
section .data
    secret dd 0xDEADBEEF
    fmt db 'User input: %s', 0xA, 0

section .bss
    buffer resb 256

section .text
    global _start
    extern printf
    extern fflush

_start:
    ; Read user input
    mov eax, 3          ; sys_read
    xor ebx, ebx        ; stdin
    mov ecx, buffer
    mov edx, 255
    int 0x80
    
    ; VULNERABLE: User input used as format string
    push buffer
    call printf         ; printf(buffer) - DANGEROUS!
    add esp, 4
    
    ; Flush libc stdout before raw exit syscall (piped stdout is fully buffered)
    push 0              ; NULL = flush all streams
    call fflush
    add esp, 4
    
    ; Can leak 'secret' or write arbitrary memory with:
    ; Input: %x.%x.%x.%x to leak stack values
    ; Input: %n to write to memory
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80