
ORG 100h

; Inicializar registros
MOV SI, 0202h
MOV CL, [SI]       ; CL = cantidad de datos
MOV CH, 00h

MOV SI, 0203h      ; SI apunta al primer dato
MOV AX, 0000h      ; Acumulador

SUMAR:
    ADD AX, [SI]   ; Sumar dato de 16 bits
    ADD SI, 2      ; Avanzar al siguiente dato
    LOOP SUMAR

; Guardar resultado en memoria
MOV SI, 0200h
MOV [SI], AX

RET
