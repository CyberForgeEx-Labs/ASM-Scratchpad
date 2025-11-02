; Simple TCP server
section .data
    sockaddr:
        dw 2            ; AF_INET
        dw 0x5C11       ; port 4444 in network byte order
        dd 0            ; INADDR_ANY
        dq 0            ; padding

section .bss
    sockfd resq 1
    clientfd resq 1

section .text
    global _start

_start:
    ; socket(AF_INET, SOCK_STREAM, 0)
    mov rax, 41         ; sys_socket
    mov rdi, 2          ; AF_INET
    mov rsi, 1          ; SOCK_STREAM
    xor rdx, rdx        ; protocol 0
    syscall
    mov [sockfd], rax
    
    ; bind(sockfd, &sockaddr, 16)
    mov rax, 49         ; sys_bind
    mov rdi, [sockfd]
    mov rsi, sockaddr
    mov rdx, 16
    syscall
    
    ; listen(sockfd, 1)
    mov rax, 50         ; sys_listen
    mov rdi, [sockfd]
    mov rsi, 1          ; backlog
    syscall
    
    ; accept(sockfd, NULL, NULL)
    mov rax, 43         ; sys_accept
    mov rdi, [sockfd]
    xor rsi, rsi        ; addr = NULL
    xor rdx, rdx        ; addrlen = NULL
    syscall
    mov [clientfd], rax
    
    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall