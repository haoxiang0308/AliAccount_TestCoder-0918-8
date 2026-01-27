section .data
    msg db 'Hello', 0

section .text
    global _start

_start:
    ; Write syscall: sys_write (1)
    mov eax, 4          ; syscall number for sys_write
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, msg        ; pointer to message
    mov edx, 5          ; message length (5 bytes)
    int 0x80            ; call kernel

    ; Exit syscall: sys_exit (1)
    mov eax, 1          ; syscall number for sys_exit
    xor ebx, ebx        ; exit status 0
    int 0x80            ; call kernel