; File I/O operations x64.
section .data
    filename db 'test.txt', 0
    content db 'Hello from Assembly!', 0xA
    content_len equ $ - content

section .bss
    fd resq 1

section .text
    global _start

_start:
    ; open(filename, O_WRONLY|O_CREAT|O_TRUNC, 0644)
    mov rax, 2          ; sys_open
    mov rdi, filename
    mov rsi, 0x241      ; O_WRONLY|O_CREAT|O_TRUNC
    mov rdx, 0644o      ; permissions
    syscall
    mov [fd], rax       ; save file descriptor
    
    ; write(fd, content, content_len)
    mov rax, 1          ; sys_write
    mov rdi, [fd]
    mov rsi, content
    mov rdx, content_len
    syscall
    
    ; close(fd)
    mov rax, 3          ; sys_close
    mov rdi, [fd]
    syscall
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall