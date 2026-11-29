
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


org 100h

    mov ax, 3
    int 10h
    
    mov ax, 1003h
    mov bx, 0
    int 10h
    
    mov ax, 0b800h
    mov ds, ax
    
    mov [02h], 'O' 
    mov [02h], 'r'
    mov [02h], 'g'
    mov [02h], 'a'
    mov [02h], 'n'
    mov [02h], 'i'
    mov [02h], 'z'
    mov [02h], 'a'
    mov [02h], 'c'
    mov [02h], 'i'
    mov [02h], 'o'
    mov [02h], 'n'
    mov [02h], ' '
    mov [02h], 'd'
    mov [02h], 'e'
    mov [02h], 'l'
    mov [02h], ' '
    mov [02h], 'C'
    mov [02h], 'o'
    mov [02h], 'm'
    mov [02h], 'p'
    mov [02h], 'u'
    mov [02h], 't'
    mov [02h], 'a'
    mov [02h], 'd'
    mov [02h], 'o'
    mov [02h], 'r'
    
    mov cx, 27
    mov di, 03h

c:
    mov [di], 11101100b
    add di, 2
    loop c
ret
  






