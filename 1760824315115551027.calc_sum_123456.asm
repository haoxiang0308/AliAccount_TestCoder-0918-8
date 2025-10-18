section .data
    num1 dd 15          ; 第一个数
    num2 dd 25          ; 第二个数
    result_msg db "The sum is: ", 0
    newline db 10, 0    ; 换行符

section .bss
    result resd 1       ; 存储结果的空间

section .text
    global _start

_start:
    ; 将两个数加载到寄存器中并计算和
    mov eax, [num1]     ; 将num1的值加载到eax寄存器
    mov ebx, [num2]     ; 将num2的值加载到ebx寄存器
    add eax, ebx        ; 计算eax + ebx，结果存储在eax中
    mov [result], eax   ; 将结果存储到result变量中

    ; 退出程序
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核