; x86汇编程序：使用寄存器计算和
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10      ; 将10加载到EAX寄存器
    mov ebx, 20      ; 将20加载到EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果是30)
    
    ; 将结果转换为字符串（简化版本，实际转换需要更多代码）
    ; 这里直接展示寄存器运算的结果
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核