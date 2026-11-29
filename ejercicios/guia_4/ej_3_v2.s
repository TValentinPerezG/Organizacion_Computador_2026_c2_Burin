@ 3. Escribir un código ARM para elevar al cuadrado un número.

    .equ SWI_Exit, 0x11		@ constante
		
	.data					@ variables
        
		numero:	.word 2	
		resultado:	.word 0
        
	.text  					@ sección de código              
        
	.global main			@ avisa al linker que main es global

main:
	ldr r0, =numero       	@ r0 = dirección de numero1 para direccionamiento directo
	ldr r1, [r0]			@ r1 = 2 carga r1 con modo de direccionamiento directo
	
    bl potencia

	ldr r0, =resultado     	@ r0 = dirección de resultado
	str r2, [r0]			@ resultado = r3 guarda r3 en la variable resultado

    b fin

potencia:
    mul r2, r1, r1
    bx lr

fin:
    swi SWI_Exit			@ salir del programa
	.end