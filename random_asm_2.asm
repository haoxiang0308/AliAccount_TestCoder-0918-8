; x86汇编程序 - 使用寄存器计算和并输出结果
section .data
    result_msg db 'Sum of 10, 20, 30, 40 = ', 0
    result_msg_len equ $ - result_msg
    newline db 10, 0

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 10         ; 第一个数
    mov ebx, 20         ; 第二个数
    mov ecx, 30         ; 第三个数
    mov edx, 40         ; 第四个数

    ; 执行加法运算
    add eax, ebx        ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx        ; eax = eax + ecx (30 + 30 = 60)
    add eax, edx        ; eax = eax + edx (60 + 40 = 100)

    ; 将结果(100)转换为ASCII字符
    ; 首先提取百位数
    mov ebx, eax        ; 保存原始值到ebx
    mov ecx, 100        ; 除数
    xor edx, edx        ; 清除edx
    div ecx             ; eax / 100, 商在eax，余数在edx
    add al, '0'         ; 转换百位为ASCII
    mov byte [hundreds_digit], al
    
    ; 提取十位数
    mov eax, edx        ; 将余数放入eax
    mov ecx, 10         ; 除数
    xor edx, edx        ; 清除edx
    div ecx             ; eax / 10, 商在eax(十位)，余数在edx(个位)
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

    ; 输出百位数
    mov eax, 4
    mov ebx, 1
    mov ecx, hundreds_digit
    mov edx, 1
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
    hundreds_digit resb 1
    tens_digit resb 1
    units_digit resb 1

