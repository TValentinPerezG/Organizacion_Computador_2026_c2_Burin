
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt
.model small


.data
datos db 0, 1, 0, 0, 2, 0, 4, 0, 0, 1, $
resultado db 00h
.code
main PROC
    

    mov ax,@data
    mov ds,ax
    
    mov cx, 10
    mov si, 0 
    mov bh,00h 

suma:         
    mov bl,datos[si]
    add resultado,bl
    inc si
    loop suma
    
    mov al, resultado
    aam
    add ah, 30h
    add al, 30h 
    mov bx, ax
    
    mov dl, bh
    mov ah, 02h
    
    mov dl, bl
    mov ah, 02h
    
    int 21h  ;interrumpcion, espera hasta que alguien aprete una tecla
    
    

ret




