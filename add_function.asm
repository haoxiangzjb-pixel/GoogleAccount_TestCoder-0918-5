section .text
    global add_numbers

; Function to add two numbers
; Takes two integer parameters in EAX and EBX, returns sum in EAX
add_numbers:
    add eax, ebx      ; Add EBX to EAX
    ret               ; Return with result in EAX