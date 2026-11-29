
ORG 100h

    MOV SI, 0201h
    MOV AL, [SI]       ; Leer el dato de 8 bits

    MOV BL, 00h        ; Contador de unos
    MOV CX, 8          ; Procesar los 8 bits

CONTAR:
    SHR AL, 1          ; Desplazar un bit hacia la derecha
                       ; El bit desplazado queda en CF

    ADC BL, 0          ; Sumar el valor del Carry a BL

    LOOP CONTAR        ; Repetir 8 veces

    MOV SI, 0200h
    MOV [SI], BL       ; Guardar la cantidad de unos

    RET
