

; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

    mov si,203h
    mov cx,[202h]
    mov ax,0h

    
acumular:
    add ax,[si]
    inc si
    inc si
    loop acumular



fin:
    mov [200h], ax   

ret





