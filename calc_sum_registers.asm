; x86汇编程序：使用寄存器计算和
section .data
    ; 定义要相加的数值
    value1 dd 100       ; 第一个值
    value2 dd 200       ; 第二个值
    result_msg db 'Calculation completed', 0xA, 0  ; 结果消息

section .bss
    result resd 1       ; 用于存储结果的空间

section .text
    global _start

_start:
    ; 将值加载到寄存器
    mov eax, [value1]   ; 加载第一个值到eax
    mov ebx, [value2]   ; 加载第二个值到ebx
    
    ; 计算和
    add eax, ebx        ; eax = eax + ebx (eax现在包含和)
    
    ; 将结果存储到内存
    mov [result], eax   ; 将eax中的结果存储到result变量
    
    ; 程序退出
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; 退出状态为0
    int 0x80            ; 调用内核