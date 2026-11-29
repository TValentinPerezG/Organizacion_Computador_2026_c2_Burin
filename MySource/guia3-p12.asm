
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h


; Mediante iteraciones rotar los 8 LSB del registro 
; BL hacia el registro BH. 


main PROC
    
    mov cx,8 ;quiero 3 loops  
rotacion:    
    clc      ;carry en 0
    rcl bl,1 ;corre en 1 y se guarda el valor en carry
    rcl bh,1 ;corre en 1 y se mueve el valor en carry
    loop rotacion
    
    
salida:
    
    ret


