### Primera mitad tema extra, segunda mitad repaso conceptual

CISC es mejor para el procesador al tener funcionamiento mas sencillo dentro de esto, a diferencia del RISC que necesita cuestionar segun lo que manda el codigo cada cosa que hara, como llevara el dato, y por lo tanto tardara mas, por lo que se prefiere esto.
RISC siempre tarda un ciclo de instrucciones, el CISC puede llegar a tardar mas.
El RISC

Intel y AMD son CISC
Los procesadores de apple son RISC, tambien celulares, tablets, televisores, etc

Se pueden notar diferencias en la complejidad de los comandos, CISC tiene mucha mayor cantidad de comandos

En el ejercicio 5 de la guia 5, el RISC es mas rapido ya que tienen las mismas instrucciones en cantidad pero el CISC es mas lento en general

En el 6, vemos que N es constantes y la frecuencia es igual, entonces T

En el 7, tenemos una tabla de cuantas instrucciones entran en un ciclo de reloj, y nos pide determinar el CPI, MIPS (millones de instrucciones por segundo) y tiempo de ejecucion

###

Programas con debug DoS
Programas con Emu8086
Programas en ARM
Memoria
Procesadores


Imprimir en pantalla habia 2 formas:
Poniendo caracteres e ir guardando de caracter en caracter.


#### Ejercicio de ejemplo 386

14. Sumar el conjunto de datos de 16 bits que comienzan en la dirección 203
y tiene una longitud dada por el dato almacenado en la dirección 202.
Elegir los datos para que su suma sea menor a 65.536. Almacenar el
resultado a partir de la dirección 200. 

;14. Sumar el conjunto de datos de 16 bits que comienzan en la dirección 203
;y tiene una longitud dada por el dato almacenado en la dirección 202.
;Elegir los datos para que su suma sea menor a 65.536. Almacenar el
;resultado a partir de la dirección 200.
;	CX <-- M[202]
;	BX <-- 203
;	AX <-- 0
;	SUMA:
;	SUMAR AX + M[BX]
;	BX <--BX + 2
;	LOOP SUMA
;	M[200] <-- AX
;	RETORNAR

org 100h

            MOV CH, 0
            MOV CL, [202h]
            MOV BX, 203h   ;dirección de inicio
            MOV AX, 0      ;acumulador en 0
suma:    
            MOV DX, [BX]   ;observar en DX el nuevo dato 
            ADC AX, [BX]   ;acumula un dato
            INC BX         ;incremento 2 veces porque son 2 bytes por dato
            INC BX
            LOOP suma
            MOV [200h], AX
            ret

Los ejercicios del parcial tendran formato similar, 

#### Ejercicio de ejemplo de ARM

Programar en ARM un subprograma que reciba como parametros 3 numeros, 

Tener cuidado con asignar los datos, con =variable
llamar contenido con [r0]
llamar una subrutina con beq, y vuelve con bx tl
sub es resta, add es suma, mul es multiplicacion
j salta

lo tengo descargado como media_ponderada_corregido


#### Ejercicio de memoria

9. Diseñar un banco de memoria RAM de 768 MBytes y 256 Bytes de ROM. Para la
memoria RAM se dispone de dos circuitos integrados de 256 Mbytes y dos de 128
MBytes. Para la memoria ROM se dispone de un circuito integrado de 128 MBytes, uno
de 64 MBytes y dos de 32 Mbytes. Se pide:
a. Indicar cuántos y cuáles circuitos integrados se van a usar.
b. Armar un mapa de memoria en el que se vea la primera dirección y la última para
cada circuito integrado.
c. Decodificar los selectores de integrado (Chip Select).
d. Dibujar el circuito.
RAM 768
2 256 MB 2 RA1 y RA2
2 128 MB 2 RA3 y RA4
ROM 256
1 128 MB A0 a A26 RO1
1 64 MB A0 a A25 RO2
2 32 MB A0 a A24 2 RO3 y RO4
RAM y ROM 1024 MB
A29 A28 A27 A26 A25 A24.. A0 1024 MB
0 0 0 ............... 0
0 0 1 .................1 RA1
Se le suma 1
0 1 0 ................0
0 1 1 ................1 RA2
Se le suma 1
1 0 0 0 .......... 0
1 0 0 1 .......... 1 RA3
Se le suma 1
1 0 1 0 .......... 0
1 0 1 1 .......... 1 RA4
Para la ROM se le suma 1
1 1 0 0 .......... 0
1 1 0 1 .......... 1 RO1
Se le suma 1
1 1 1 0 0........ 0
1 1 1 0 1 ....... 1 RO2
Se le suma 1
1 1 1 1 0 0 .. 0
1 1 1 1 0 1 .. 1 RO3
Se le suma 1
1 1 1 1 1 0 .. 0
1 1 1 1 1 1 .. 1 RO4
A29 A28 A27 A26 A25
0 0 x x x RA1
0 1 X X X RA2
1 0 0 X X RA3
1 0 1 X X RA4
1 1 0 X X RO1
1 1 1 0 X RO2
1 1 1 1 0 RO3
1 1 1 1 1 RO4

La idea en este ejercicio es que entre la RAM y el ROM ofmran 1024, un Gbyte

256 MB 2^28 de A0 a A27 RA1 y RA2
128 MB 2^27 de A0 a A26 RA3, RA4 y RO1
64 MB 2^26 de A0 a A25 RO2
32 MB 2^25 de A0 a A24 RO3, RO4

RAM y ROM 1024 MB

A29 A28 A27 A26 A25 A24 .... A0 1024 MB
 0   0   0   0   0   0        0  
 0   0   1   1   1   1        1 RA1 Hasta A27 lo selecciona con A29 y A28 en 0
 0   1   0   0   0   0        0 Inicio RA2
 0   1   1   1   1   1        1 RA2 Hasta A27
 1   0   0   0   0   0        0 Inicio RA3
 1   0   0   1   1   1        1 RA3 Hasta A26
 1   0   1   0   0   0        0 Inicio RA4
 1   0   1   1   1   1        1 RA4 Hasta A26, RAM de 768
 1   1   0   0   0   0        0 Inicio RO1
 1   1   0   1   1   1        1 RO1 Hasta A26
 1   1   1   0   0   0        0 Inicio RO2
 1   1   1   0   1   1        1 RO2 Hasta A25
 1   1   1   1   0   0        0 Inicio RO3
 1   1   1   1   0   1        1 RO3 Hasta A24
 1   1   1   1   1   0        0 Inicio RO4
 1   1   1   1   1   1        1 R04 Hasta A24, ROM DE 256 
 Total 1024

A29 A28 A27 A26 A25 A24
 0   0   X   X   X   X  RA1
 0   1   X   X   X   X  RA2
 1   0   0   x   x   x  RA3
 1   0   1   x   x   x  RA4
 1   1   0   x   x   x  RO1
 1   1   1   0   x   x  RO2
 1   1   1   1   0   x  RO3
 1   1   1   1   1   X  RO4 

 Se grafica con estos tipos de datos especificos entrando en cada grupo


#### Otro ejemplo de assembly

Mostrar en pantalla suma de 10 datos

lo paso por coso, tengo que ver bien que parte es la de mostrar, eso es lo mas importante porque lo otro lo entiendo bastante

#### Procesadores

CISC o RISC son las preguntas


Los ejercicios claves son los de assembly, memoria y ARM, pero mas que nada assembly