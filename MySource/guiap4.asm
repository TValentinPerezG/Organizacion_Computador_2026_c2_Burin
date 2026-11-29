
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

    mov ax, 0b800h
    mov ds, ax
    mov bx, 0000
    mov ax, 0141h 
cicle: 
    mov [bx], ax  
    inc bx
    inc bx
    inc ah
    inc al
    cmp bx, 32h
    jle cicle
exit:
    ret




