.model small

.code   

inicio:
    xor Al,Al       ;contador=0
    mov Bl,[201h]   ;cargo dato
    mov Cx,8h       ;cargo loops
    
shift:
    shl Bl,1        ;bit=1?
    jnc siguiente   ;no, siguiente
    inc Al          ;si, lo cuento

siguiente:
    loop shift      ;siguiente bit
 
guardar:
    mov Di,200h     ;cargo area
    stosb           ;guardo contador
    
    end