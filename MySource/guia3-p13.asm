
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

;Realizar el checksum (suma de chequeo mediante XOR)
;del conjunto de datos que comienzan en la dirección 
;202 y tiene una longitud dada por el dato almacenado
;en la dirección 201. Almacenar el resultado en la
;dirección 200.

    
    mov si, 0201h
    mov cl, [si]
    mov ch, 00h
    
    mov si, 0202h
    mov ax, 0000h

checksum:
    
    mov bx,[si]    
    xor bx,ax
    add ax,bx
    inc si
    loop checksum    
        
salida:
    
    mov si,0200h 
    mov [si],ax
    ret




