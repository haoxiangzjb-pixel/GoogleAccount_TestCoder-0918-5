section .data
    result_msg db 'Sum of registers: ', 0
    newline db 10, 0

section .bss
    sum resb 4

section .text
    global _start

_start:
    ; Initialize some values in registers
    mov eax, 10      ; First value
    mov ebx, 20      ; Second value
    mov ecx, 30      ; Third value
    mov edx, 40      ; Fourth value

    ; Calculate sum of all four registers
    mov esi, eax     ; Copy eax to esi
    add esi, ebx     ; esi = eax + ebx
    add esi, ecx     ; esi = eax + ebx + ecx
    add esi, edx     ; esi = eax + ebx + ecx + edx

    ; Store the result
    mov [sum], esi

    ; Print result message (simplified - just exit for now)
    ; In a real program, we'd print the actual sum value

    ; Exit program
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80