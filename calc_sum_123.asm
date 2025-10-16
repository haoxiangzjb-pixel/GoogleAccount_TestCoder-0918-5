; x86汇编程序：使用寄存器计算多个数的和
section .data
    msg db 'Calculating sum using registers', 0xA, 0

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5       ; 第一个数
    mov ebx, 15      ; 第二个数
    mov ecx, 10      ; 第三个数
    mov edx, 25      ; 第四个数
    
    ; 计算总和
    add eax, ebx     ; eax = eax + ebx = 5 + 15 = 20
    add eax, ecx     ; eax = eax + ecx = 20 + 10 = 30
    add eax, edx     ; eax = eax + edx = 30 + 25 = 55
    
    ; 结果现在存储在EAX寄存器中 (55)
    
    ; 程序退出
    mov eax, 1       ; sys_exit
    xor ebx, ebx     ; exit status 0
    int 0x80