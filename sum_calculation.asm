section .data
    num1 dd 10          ; 定义第一个数
    num2 dd 20          ; 定义第二个数
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将num1的值加载到EAX寄存器
    mov eax, [num1]
    
    ; 将num2的值加载到EBX寄存器
    mov ebx, [num2]
    
    ; 将EAX和EBX相加，结果存储在EAX中
    add eax, ebx
    
    ; 将结果存储到result变量中
    mov [result], eax
    
    ; 退出程序
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核