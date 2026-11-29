
; En las direcciones 0100 y 0101 hay dos enteros 
; positivos. Ubicar en la
; dirección 0102 el menor de los dos 


org 100h

    mov al,[0100h]
    cmp al,[0101h]
    jb Salida ;100 es mayor a 101 
    mov al,[0101h];100 no es mayor que 101

Salida:
    mov [0102h],al ;guardo menor en 102
    ret




