; File I/O operations
section .data
    filename db 'test.txt', 0
    content db 'Hello from Assembly!', 0xA
    content_len equ $ - content

section .bss
    fd resd 1

section .text
    global _start

_start:
    ; open(filename, O_WRONLY|O_CREAT|O_TRUNC, 0644)
    mov eax, 5          ; sys_open
    mov ebx, filename
    mov ecx, 0x241      ; O_WRONLY|O_CREAT|O_TRUNC
    mov edx, 0644o      ; permissions
    int 0x80
    mov [fd], eax       ; save file descriptor
    
    ; write(fd, content, content_len)
    mov eax, 4          ; sys_write
    mov ebx, [fd]
    mov ecx, content
    mov edx, content_len
    int 0x80
    
    ; close(fd)
    mov eax, 6          ; sys_close
    mov ebx, [fd]
    int 0x80
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80