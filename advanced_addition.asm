; 高级x86汇编程序 - 使用多个寄存器进行加法运算
section .data
    msg db 'Calculating sum using registers...', 10, 0

section .bss

section .text
    global _start

_start:
    ; 初始化多个寄存器
    mov eax, 10      ; 第一个操作数
    mov ebx, 20      ; 第二个操作数
    mov ecx, 30      ; 第三个操作数
    mov edx, 40      ; 第四个操作数
    
    ; 执行一系列加法运算
    add eax, ebx     ; eax = eax + ebx = 10 + 20 = 30
    add eax, ecx     ; eax = eax + ecx = 30 + 30 = 60
    add eax, edx     ; eax = eax + edx = 60 + 40 = 100
    
    ; 结果现在在EAX寄存器中
    ; 可以将结果存储到内存或其他寄存器
    mov edi, eax     ; 将结果保存到EDI寄存器
    
    ; 使用栈来保存中间结果
    push eax         ; 将结果压入栈
    pop esi          ; 从栈中弹出结果到ESI寄存器
    
    ; 最终结果现在在EAX, EDI和ESI寄存器中
    ; 程序退出
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核