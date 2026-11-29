
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov si, 3003h  
mov bl, [3002h]
mov cx, [3001h]
dec cx


revisar_num:
    cmp [si], bl
    jl act_min
    inc si  
    loop revisar_num
    jmp guardar

act_min:
    mov bl, [si]
    jmp revisar_num

guardar:   
    mov [3000h], bx

ret




