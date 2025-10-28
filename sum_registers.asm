; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（可选）

section .text
    global _start

_start:
    ; 将两个数值加载到寄存器中
    mov eax, 15      ; 将15加载到EAX寄存器
    mov ebx, 25      ; 将25加载到EBX寄存器
    
    ; 计算和
    add eax, ebx     ; EAX = EAX + EBX，结果为40
    
    ; 将结果保存到另一个寄存器
    mov ecx, eax     ; 将结果从EAX复制到ECX
    
    ; 程序退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核