; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（可选）
    msg db 'Sum result: ', 0
    result_str db '        ', 10, 0  ; 用于存储结果字符串

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算示例
    mov eax, 10      ; 将10放入EAX寄存器
    mov ebx, 20      ; 将20放入EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果为30)
    
    ; 将结果存储到内存中
    mov [result], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

section .bss
    result resd 1    ; 为结果预留4字节空间