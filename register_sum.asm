; x86汇编程序 - 使用寄存器计算多个数的和
section .data
    ; 数据段（可选）

section .bss
    ; 未初始化数据段

section .text
    global _start

_start:
    ; 使用不同的寄存器存储不同的值
    mov eax, 5       ; 存储第一个数
    mov ebx, 10      ; 存储第二个数
    mov ecx, 15      ; 存储第三个数
    mov edx, 20      ; 存储第四个数
    
    ; 将所有寄存器的值相加
    ; 方法1: 逐步累加到一个寄存器
    mov esi, eax     ; 将eax的值复制到esi作为累加器
    add esi, ebx     ; esi = esi + ebx
    add esi, ecx     ; esi = esi + ecx
    add esi, edx     ; esi = esi + edx
    
    ; 此时esi寄存器包含总和 (5 + 10 + 15 + 20 = 50)
    
    ; 方法2: 直接在eax中累加
    mov eax, 5       ; 重置eax为第一个数
    add eax, ebx     ; eax = eax + ebx (5 + 10 = 15)
    add eax, ecx     ; eax = eax + ecx (15 + 15 = 30)
    add eax, edx     ; eax = eax + edx (30 + 20 = 50)
    
    ; 现在eax和esi寄存器都包含相同的和值50
    
    ; 使用寄存器间接寻址存储结果
    mov edi, esi     ; 将结果复制到edi
    
    ; 程序正常退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    xor ebx, ebx     ; 设置退出状态为0
    int 0x80         ; 调用Linux内核