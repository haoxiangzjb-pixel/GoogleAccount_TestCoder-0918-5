; x86 Assembly program to calculate sum of registers
section .data
    ; Data section - not used in this simple example

section .bss
    ; Uninitialized data section
    result resd 1    ; Reserve 1 double word for result

section .text
    global _start

_start:
    ; Load initial values into registers
    mov eax, 5       ; First number
    mov ebx, 15      ; Second number
    mov ecx, 25      ; Third number
    mov edx, 35      ; Fourth number

    ; Calculate the sum using different approach
    ; Add all registers to eax which will hold our final sum
    add eax, ebx     ; eax = eax + ebx = 5 + 15 = 20
    add eax, ecx     ; eax = eax + ecx = 20 + 25 = 45
    add eax, edx     ; eax = eax + edx = 45 + 35 = 80

    ; Store the result in memory
    mov [result], eax

    ; The sum of 5 + 15 + 25 + 35 = 80 is now in eax and stored in [result]

    ; Exit system call
    mov eax, 1       ; sys_exit system call number
    mov ebx, 0       ; exit status
    int 0x80         ; call kernel