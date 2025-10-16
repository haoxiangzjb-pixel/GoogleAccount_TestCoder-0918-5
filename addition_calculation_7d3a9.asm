section .data
    ; 定义一些数据（可选，这里只是为了展示结构）
    result_msg db 'Calculation completed', 0

section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 10      ; 将数字10加载到EAX寄存器
    mov ebx, 20      ; 将数字20加载到EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX，即 EAX = 10 + 20 = 30
    
    ; 此时EAX寄存器中存储了计算结果30
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    xor ebx, ebx     ; 设置退出状态为0
    int 0x80         ; 调用内核