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
    mov eax, 4
    mov ebx, 1
    mov ecx, prompt
    mov edx, prompt_len
    int 0x80
    
    ; Read input (NO LENGTH CHECK - VULNERABLE)
    mov eax, 3          ; sys_read
    mov ebx, 0          ; stdin
    mov ecx, buffer     ; destination
    mov edx, 128        ; reading MORE than buffer size!
    int 0x80
    
    ; This function can be overflowed
    call vulnerable_function
    
    ; Exit
    mov eax, 1
    xor ebx, ebx
    int 0x80

vulnerable_function:
    push ebp
    mov ebp, esp
    sub esp, 16         ; local buffer
    
    ; Copy data (vulnerable to overflow)
    mov esi, buffer
    lea edi, [ebp-16]
    mov ecx, 128        ; copying too much!
    rep movsb
    
    leave
    ret