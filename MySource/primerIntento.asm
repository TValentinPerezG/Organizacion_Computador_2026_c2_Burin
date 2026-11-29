    org 100h
    
    mov ax,b800
    mov ds,ax
    mov bx,0000
    mov ax,0141
    mov [bx],ax
    inc bx
    inc bx
    inc ah
    inc al
    cmp bx,+3B
    jle 010B
    int 20