@ 2. Escribir un programa para ARM que sume 8 elementos de un arreglo 
@ almacenado en una variable. Los números son enteros.

        
    .equ SWI_Exit, 0x11		@ constante
		
	.data					@ variables
        
	numeros:	.word 1, 2, 3, 4, 5, 6, 7, 8	
	resultado:	.word 0

    cantidad:   .word 8
        
	.text  					@ sección de código              
        
	.global main			@ avisa al linker que main es global

main:
    ldr r1, =numeros
    ldr r0, =resultado
	ldr r3, [r0]
	ldr r0, =cantidad  
    ldr r4, [r0]    
sumar:
    ldr r2, [r1]
    add r3, r2, r3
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