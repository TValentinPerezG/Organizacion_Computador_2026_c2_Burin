@ 4. Escribir un programa que eleve al cuadrado cada elemento 
@ de un arreglo y los sume.


    .equ SWI_Exit, 0x11		@ constante
		
	.data					@ variables
        
	numeros:	.word 1, 2, 3, 	
	resultado:	.word 0

    cantidad:   .word 3
        
	.text  					@ sección de código              
        
	.global main			@ avisa al linker que main es global

main:
    ldr r1, =numeros
    ldr r0, =resultado
	ldr r3, [r0]
    ldr r5, [r0]
	ldr r0, =cantidad  
    ldr r4, [r0]    
sumar:
    ldr r2, [r1]  
    mul r5, r2, r2
    add r3, r5, r3
    add r1, r1, #4          @ me muevo en el arreglo
    sub r4, r4, #1     	@ r0 = dirección de resultado
    cmp r4, #0
    bne sumar
cargar:
    ldr r0, =resultado
    str r3, [r0]

salir:
    swi SWI_Exit			@ salir del programa
	.end