
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov si, 203h 
mov cx, [203h]
mov ax, 0h
mov bx, 0h
mov dx, 0h

cmp_num:
    inc si
    cmp [si], 0h
    jl negativo
    je cero
    jg positivo
    

negativo:
    inc ax
    loop cmp_num
    jmp fin
    
cero:
    inc bx
    loop cmp_num
    jmp fin

positivo:
    inc dx
    loop cmp_num
    jmp fin
    
fin:
    mov [200h], bx ;los 0 en 200h
    mov [201h], dx ;los pos en 201h
    mov [202h], ax ;los neg en 202h

ret




