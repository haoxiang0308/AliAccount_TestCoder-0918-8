; x86汇编程序 - 使用寄存器计算和并输出结果
section .data
    result_msg db 'Sum of 5, 15, 25, 35 = ', 0
    result_msg_len equ $ - result_msg
    newline db 10, 0

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 5          ; 第一个数
    mov ebx, 15         ; 第二个数
    mov ecx, 25         ; 第三个数
    mov edx, 35         ; 第四个数

    ; 执行加法运算
    add eax, ebx        ; eax = eax + ebx (5 + 15 = 20)
    add eax, ecx        ; eax = eax + ecx (20 + 25 = 45)
    add eax, edx        ; eax = eax + edx (45 + 35 = 80)

    ; 将结果(80)转换为ASCII字符
    ; 首先提取十位数
    mov ebx, 10         ; 除数
    xor edx, edx        ; 清除edx
    div ebx             ; eax / 10, 商在eax(十位)，余数在edx(个位)
    add al, '0'         ; 转换十位为ASCII
    mov byte [tens_digit], al
    
    ; 个位数在edx中
    add dl, '0'         ; 转换个位为ASCII
    mov byte [units_digit], dl

    ; 输出结果信息
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, result_msg ; 消息
    mov edx, result_msg_len ; 长度
    int 0x80

    ; 输出十位数
    mov eax, 4
    mov ebx, 1
    mov ecx, tens_digit
    mov edx, 1
    int 0x80

    ; 输出个位数
    mov eax, 4
    mov ebx, 1
    mov ecx, units_digit
    mov edx, 1
    int 0x80

    ; 输出换行
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80

    ; 退出程序
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; 退出状态
    int 0x80

section .bss
    tens_digit resb 1
    units_digit resb 1