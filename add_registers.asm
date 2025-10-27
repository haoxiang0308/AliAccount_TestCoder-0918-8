; x86汇编程序：使用寄存器计算两个数的和
section .data
    num1 dd 15          ; 定义第一个数
    num2 dd 25          ; 定义第二个数

section .text
    global _start

_start:
    ; 将两个数加载到寄存器中
    mov eax, [num1]     ; 将num1的值加载到eax寄存器
    mov ebx, [num2]     ; 将num2的值加载到ebx寄存器
    
    ; 执行加法运算
    add eax, ebx        ; eax = eax + ebx
    
    ; 结果现在存储在eax寄存器中
    ; 在这里我们可以将结果存储回内存或进行其他操作
    
    ; 退出程序
    mov ebx, 0          ; 退出状态
    mov eax, 1          ; sys_exit系统调用号
    int 0x80            ; 调用内核