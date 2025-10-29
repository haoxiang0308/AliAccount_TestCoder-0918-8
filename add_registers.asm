; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 10      ; 第一个数
    mov ebx, 20      ; 第二个数
    mov ecx, 30      ; 第三个数
    mov edx, 40      ; 第四个数

    ; 计算和（将所有值相加）
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx     ; eax = eax + ecx (30 + 30 = 60)
    add eax, edx     ; eax = eax + edx (60 + 40 = 100)

    ; 结果现在存储在eax寄存器中
    ; 将结果转换为字符串并打印（简化版本，实际实现可能需要更复杂的转换）

    ; 退出程序
    mov ebx, 0       ; 退出码
    mov eax, 1       ; sys_exit系统调用
    int 0x80