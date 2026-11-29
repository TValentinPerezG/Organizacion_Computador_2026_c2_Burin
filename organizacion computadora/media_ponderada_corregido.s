@Programar en ARM un subprograma que reciba como parámetros tres números a1, a2 y a3 almacenados en el área .data con la directiva @.word. Este subprograma debe realizar las siguientes operaciones:
@a. Calcular la media ponderada(a1 . p1 + a2 . p2 + a3 . p3), considerando los pesos p1 = 2, p2 = 3 y p3 = 5 para los números, 
@respectivamente.
@b. Indicar cómo hacer que este subprograma pueda ser invocado desde otros módulos.
@ c. Mostrar el contenido de los registros al finalizar la ejecución del subprograma.
@(Resolverlo con iteraciones y documentar cada sección del código).
@ Simulador https://cpulator.01xz.net/?sys=arm-de1soc
			.data        
			a1:		.word 5
			a2: 	.word 6
			a3: 	.word 1
			p1:		.word 2
			p2:		.word 3
			p3:		.word 5
	 resultado: 	.word 0
	  
			.text
			.global main
		
		main:
			ldr r0,=a1
			ldr r1,[r0]
			ldr r0,=a2
			ldr r2,[r0]
			ldr r0,=a3
			ldr r3,[r0]
			mov r4,#0  @ Resultado
			mov r9,#3  @ para las operaciones
med_pond:	cmp r9,#0	 
			beq fin
			cmp r9,#1
			beq operar1
			cmp r9, #2
			beq operar2
			cmp r9, #3
			beq operar3
			b med_pond
			
operar1:	ldr r0,=p1
			ldr r0,[r0]
			mul r5, r1, r0
			add r4, r4, r5
			sub r9,r9,#1
			b med_pond
			
			
operar2:	ldr r0,=p2
			ldr r0,[r0]
			mul r6, r2, r0
			add r4, r4, r6
			sub r9,r9,#1
			b med_pond
			
			
operar3:	ldr r0,=p3
			ldr r0,[r0]
			mul r7, r3, r0
			add r4, r4, r7
			sub r9,r9,#1
			b med_pond
			
    fin:	ldr r0,=resultado
			str r4, [r0]
			
			.end
			