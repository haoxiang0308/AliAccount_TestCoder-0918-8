; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db "The sum is: ", 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 15      ; 第一个数存入EAX寄存器
    mov ebx, 25      ; 第二个数存入EBX寄存器
    
    ; 执行加法运算
    add eax, ebx     ; EAX = EAX + EBX
    
    ; 将结果存储到内存
    mov [result], eax
    
    ; 准备输出结果
    ; 这里简化输出，实际可能需要转换为字符串
    
    ; 系统调用退出
    mov eax, 1       ; sys_exit
    xor ebx, ebx     ; exit status = 0
    int 0x80