section .text
    global add_numbers

; Function to add two numbers
; Receives two integers as parameters and returns their sum
add_numbers:
    ; Function prologue
    push ebp
    mov ebp, esp

    ; Load the two parameters from the stack
    mov eax, [ebp + 8]   ; First parameter
    mov ebx, [ebp + 12]  ; Second parameter

    ; Add the two numbers
    add eax, ebx         ; Result stored in eax

    ; Function epilogue
    mov esp, ebp
    pop ebp
    ret                  ; Return with result in eax