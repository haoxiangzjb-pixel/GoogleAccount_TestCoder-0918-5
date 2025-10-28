; x86汇编程序 - 使用寄存器计算和 (随机命名版本)
section .data
    ; 数据段

section .text
    global _start

_start:
    ; 使用不同的寄存器进行加法运算
    mov eax, 100     ; 将100加载到EAX寄存器
    mov edx, 50      ; 将50加载到EDX寄存器
    
    ; 计算和
    add eax, edx     ; EAX = EAX + EDX，结果为150
    
    ; 将结果保存到内存位置（通过寄存器）
    mov ebx, eax     ; 将结果从EAX复制到EBX寄存器
    
    ; 使用更多寄存器进行额外计算
    mov ecx, 25      ; 将25加载到ECX寄存器
    add ebx, ecx     ; EBX = EBX + ECX，结果为175
    
    ; 程序退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核