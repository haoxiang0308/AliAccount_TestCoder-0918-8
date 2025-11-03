section .data
    msg db 'Loop iteration: ', 0
    counter db 0

section .text
    global _start

_start:
    mov ecx, 10          ; Set loop counter to 10

loop_start:
    cmp ecx, 0           ; Compare counter with 0
    je loop_end          ; Jump to loop_end if counter is 0

    ; Print message
    mov eax, 4           ; sys_write system call
    mov ebx, 1           ; stdout file descriptor
    mov edx, 16          ; length of message
    int 0x80             ; call kernel

    ; Decrement counter
    dec ecx

    ; Print current counter value
    mov eax, 4           ; sys_write system call
    mov ebx, 1           ; stdout file descriptor
    mov edx, 1           ; length of character
    int 0x80             ; call kernel

    ; Newline
    mov eax, 4           ; sys_write system call
    mov ebx, 1           ; stdout file descriptor
    mov edx, 1           ; length of character
    int 0x80             ; call kernel

    jmp loop_start       ; Jump back to loop_start

loop_end:
    ; Exit program
    mov eax, 1           ; sys_exit system call
    mov ebx, 0           ; exit status
    int 0x80             ; call kernel