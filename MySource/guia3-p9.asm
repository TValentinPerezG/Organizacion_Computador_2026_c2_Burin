
; Un byte se encuentra en la dirección 0100. 
; Ubicar en la dirección 0101 su
; nible más significativo.  

org 100h

mov al,[0100h] ; guardo el byte de 0100 en al
mov cl,04h ; se guarda 4 en el cl para trasladar
shr al,cl ; muevo el valor de al 4 espacios
mov [0101h],al ; guardo el valor movido en 0101

ret




