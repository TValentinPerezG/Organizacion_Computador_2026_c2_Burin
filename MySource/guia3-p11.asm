
; A partir de la dirección 0200 hay un número de 
; 3 bytes de longitud. Luego de ese número, 
; en la dirección siguiente de la memoria, hay otro 
; número de 24 bits. Sumar los dos números y 
; guardar el resultado a partir de la
; dirección posterior al segundo número. 


main PROC
    
    mov si,202h ; primer numero
    mov di,205h ; segundo numero
    mov bx,208h ; donde guardo el resultado
    mov cx,3 ;quiero 3 loops  
suma:    
    mov al,[si] ; paso el valor del primero numero
    mov dl,[di] ; paso el valor del segundo numero
    adc al,dl ; sumo con el carry
    mov [bx],al ; guardo el dato en el resultado
    dec si 
    dec di
    dec bx ; disminuyo todas las posiciones para el siguiente lugar
    loop suma
    
    jnc salida ; si no tiene carry salto a la salida

    mov al,[208h] 
    mov [209h],al
    mov al,[207h]
    mov [208h],al
    mov al,[206h]
    mov [207h],al ; si tiene carry, muevo los valores una posicion
    mov [206h],1 ; y agrego un uno a la primer posicion
    
    
salida:
    
    ret




