; x86汇编程序 - 使用寄存器计算和 (随机命名文件)
section .data
    result_msg db 'Sum of registers: ', 0
    len equ $ - result_msg

section .text
    global _start

_start:
    ; 将数值加载到寄存器中进行计算
    mov eax, 5       ; 第一个操作数
    mov ebx, 15      ; 第二个操作数
    mov ecx, 25      ; 第三个操作数
    mov edx, 35      ; 第四个操作数

    ; 使用寄存器执行加法运算
    add eax, ebx     ; eax = eax + ebx = 5 + 15 = 20
    add eax, ecx     ; eax = eax + ecx = 20 + 25 = 45
    add eax, edx     ; eax = eax + edx = 45 + 35 = 80

    ; 将最终和保存到内存位置（如果需要）
    mov [sum_location], eax

    ; 系统调用退出
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

section .bss
    sum_location resd 1   ; 为保存结果分配4字节空间