; x86 Assembly program to calculate sum of registers
section .data
    ; Data section (not used in this example)

section .bss
    ; Uninitialized data section

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, 5       ; First operand
    mov ebx, 15      ; Second operand
    mov ecx, 25      ; Third operand
    
    ; Calculate sum using different approach
    lea edx, [eax + ebx]  ; Load effective address: edx = eax + ebx
    add edx, ecx          ; Add ecx to get final sum: edx = eax + ebx + ecx

    ; The sum is now in edx register
    ; For this example, we'll just exit cleanly
    mov eax, 1       ; sys_exit system call
    xor ebx, ebx     ; exit status 0
    int 0x80         ; invoke system call