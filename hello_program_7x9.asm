section .data
    hello_msg db 'Hello', 0xA    ; Message to print followed by newline
    msg_len equ $ - hello_msg    ; Length of the message

section .text
    global _start

_start:
    ; Write system call
    mov eax, 4          ; sys_write system call number
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, hello_msg  ; message to write
    mov edx, msg_len    ; number of bytes to write
    int 0x80            ; call kernel

    ; Exit system call
    mov eax, 1          ; sys_exit system call number
    xor ebx, ebx        ; exit status 0
    int 0x80            ; call kernel