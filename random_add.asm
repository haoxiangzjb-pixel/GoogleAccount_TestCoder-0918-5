section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 5      ; 将5放入寄存器eax
    mov ebx, 10     ; 将10放入寄存器ebx
    add eax, ebx    ; eax = eax + ebx，结果为15

    ; 退出程序
    mov ebx, 0      ; 退出状态码
    mov eax, 1      ; 系统调用号（sys_exit）
    int 0x80        ; 调用内核