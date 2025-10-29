section .data
    result_msg db 'Sum of registers: ', 0
    newline db 10, 0

section .bss
    sum resb 4

section .text
    global _start

_start:
    ; Initialize some registers with values
    mov eax, 10      ; First value
    mov ebx, 20      ; Second value
    mov ecx, 30      ; Third value
    mov edx, 40      ; Fourth value

    ; Add all the register values together
    mov edi, eax     ; Copy eax to edi
    add edi, ebx     ; Add ebx to edi
    add edi, ecx     ; Add ecx to edi
    add edi, edx     ; Add edx to edi

    ; Store the result in memory
    mov [sum], edi

    ; Exit program
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80