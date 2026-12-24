; Simple TCP server
section .data
    port dw 0x5C11      ; port 4444 in network byte order (DECIMAL TO HEX)

section .bss
    sockfd resd 1
    clientfd resd 1

section .text
    global _start

_start:
    ; socket(AF_INET, SOCK_STREAM, 0)
    mov eax, 102        ; sys_socketcall
    mov ebx, 1          ; SYS_SOCKET
    push 0              ; protocol
    push 1              ; SOCK_STREAM
    push 2              ; AF_INET
    mov ecx, esp
    int 0x80
    mov [sockfd], eax
    
    ; bind(sockfd, &sockaddr_in{AF_INET, port, INADDR_ANY}, 16)
    sub esp, 8          ; sin_zero padding (sockaddr_in is 16 bytes)
    push 0              ; INADDR_ANY
    push word [port]    ; port (network byte order)
    push word 2         ; AF_INET
    mov edx, esp        ; edx = &sockaddr_in
    
    mov eax, 102        ; sys_socketcall
    mov ebx, 2          ; SYS_BIND
    push 16             ; addrlen
    push edx            ; addr
    push dword [sockfd] ; sockfd
    mov ecx, esp
    int 0x80
    
    ; listen(sockfd, 1)
    mov eax, 102        ; sys_socketcall
    mov ebx, 4          ; SYS_LISTEN
    push 1              ; backlog
    push dword [sockfd]
    mov ecx, esp
    int 0x80
    
    ; accept(sockfd, NULL, NULL)
    mov eax, 102        ; sys_socketcall
    mov ebx, 5          ; SYS_ACCEPT
    push 0              ; addrlen
    push 0              ; addr
    push dword [sockfd]
    mov ecx, esp
    int 0x80
    mov [clientfd], eax
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80