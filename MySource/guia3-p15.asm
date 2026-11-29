
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

    mov si,204h
    mov cl,[203h]
    mov ax,0h
    mov bl,08h

revisar_bit:
    mov dl,[si]
    and dl,bl
    inc si
    cmp dl,bl
    je incremento
    loop revisar_bit
    jmp fin

incremento:
    inc ax
    loop revisar_bit

fin:
    mov [200h], ax   

ret




