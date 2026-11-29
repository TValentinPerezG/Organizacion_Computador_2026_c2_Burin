
ORG 100h

    MOV SI, 0201h      ; Inicio de la cadena
    MOV BL, 00h        ; Inicializar contador

CONTAR:
    MOV AL, [SI]       ; Leer un caracter
    CMP AL, 03h        ; ¿Es ETX?
    JE FIN             ; Si es ETX, terminar

    INC BL             ; Incrementar cantidad
    INC SI             ; Avanzar al siguiente caracter
    JMP CONTAR         ; Repetir

FIN:
    MOV [0200h], BL    ; Guardar cantidad de caracteres

    RET
