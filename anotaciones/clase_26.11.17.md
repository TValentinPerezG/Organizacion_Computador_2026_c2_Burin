### Pila en AMD

Se usa push para poner un elemento en la pila, y pop para quitar el elemento mas alto de la pila

Branch and Link (BL) salta a una funcion, y BX vuelve de la funcion al programa principal

Para la pila, la variable es innecesaria, ya que solo guarda los datos dentro de si, por lo que se podrian hasta pisar las variables.

## Ejercicio

Ej 5 de la guia:
5. Escribir un programa que utilice una función que calcula la suma de dos números. El
programa principal le pasa los parámetros a la función mediante la pila.

Se codigica que en la direccion r6 y usando BL utiliza r14 para mantener un seguimiento del sistema 

.data

numero1: .word 2
numero2: .word 5
resultado: .word 0

.text
 .global main

main:
    ldr r0, =numero1
    ldr r1, [r0]
    ldr r0, =numero2
    ldr r2, [r0]

    push {r1, r2} @push {r2}

    bl suma @PC = direccion de suma LR = direccion de pop {r6}

    pop {r6} @ guarda en el r6 lo que hay en la cima de la pila, en este caso el resultado
    ldr r0, =resultado
    str r6, [r0]
    b fin

suma:  
    pop {r4, r5}    @pop {r5}
    add r3, r4, r5
    push {r3}
    bx lr @vuelve a luego de la llamada del bl

fin:
    .end

## LEDs y Switches

Se relacionan con los dispositivos de entrada y salida, y se puede representar en el ARM con el simulador. Podemos usar switch y LED para apagarlos y prenderlos

Ahora el profesor nos dio el codigo
Declaramos los switch y la led como .equ para que sean directivas, por lo que se ejecutan en el tiempo de ensamblado, no en el de ejecucion.
En esto se guardan direcciones, por ej .equ SWITCH, 0xFF200040

_start:

inicio:
    ldr r0, =SWITCH
    ldr r1, [r0] @ leer el switch

    ldr r0,  =LED
    str r, [r0] @escribir en el LED segun mi switch

    @retardo
    ldr r2, =3000000

espera:
    subs r2, r2, #1
    bne espera

    b inicio @vuelvo a inicio




## Unidad 5

Preguntas de procesadores y RAM

Se relaciona con lo que vimos en una imagen previa de perifericos de entrada/salida

RAM DE 1 MByte con los cricuitos itegrados:
un circuito integrado de 256 Kbytes,
dos de 128 Kbytes
uno de 512 Kbytes

1) Ver cuantas lineas del bus de direcciones entran a cada integrado
    1 Mbyte
   1 Kbyte = 2^10 Bytes = 1024 Bytes
   1Kbyte * 1Kbyte = 2^10 bytes * 2^10 bytes = 2^20 bytes = 1Mbyte
   1Kbyte * 1Kbyte * 1Kbyte = 2^30 bytes = 1Mbyte * 1Kbyte = 1Gbyte

Direccionar RAM de 1 MByte => 2^20 Bytes => A0 hasta A19

|               procesador              |
|_______________________________________|
 |    | |    |  . . . . . . . .|  |   |
 A19 18 17  16                 A2 A1 A0

256 Kbytes = 2^8 * 2^10 = 2^18 --> desde A0 hasta A17 
256 = 2^8
K = 2^10

512 Kbytes = 2^9 * 2^10 = 2^19 --> desde A0 hasta A18 <--- IC1
512 = 2^9
k = 2^10

128 Kbytes = 2^7 * 2^10 = 2^17 --> desde A0 hasta A16 <--- IC3 e IC4 porque son 2 por el enunciado
128 = 2^7
K = 2^10

2) Mapa de memoria
A19 A18 A17 A16 .....  A1 A0
0    0   0   0         0  0     Primer direccion de de IC1
0    0   0   0         0  1
...........................
0    1   1   1         1  1     Ultima direccion de IC1 
1    0   0   0         0  0     Primera direccion de IC2
...........................
1    0   1   1         1  1     Ultima direccion de IC2
1    1   0   0         0  0     Primera direccion de IC3
1    1   0   0         0  1     Segunda direccion de IC3
...........................
1    1   0   1         1  1     Ultima direccion de IC3
1    1   1   0         0  0     Primera direccion de IC4
1    1   1   0         0  1     Segunda direccion de IC4
...........................
1    1   1   1         1  1     Ultima direccion de IC4

3) Decodificacion de chip select

A19 A18 A17
0    X   X   CS1 Para habilitar IC1
1    0   X   CS2 Para habilitar IC2
1    1   0   CS3 Para habilitar IC3
1    1   1   CS4 Para habilitar IC4

IMPORTANTE MUCHOS NO LO ENTIENDEN BIEN
4) 
Se grafica, por un lado la devolucion y hasta que valor va con (D0....D7) y por el otro lado cada IC y que condiciones debe cumplir el chip select para denotar el funcionamiento.
Nos dieron una imagen con otro ejercicio muy similar que si tiene graficado la resolucion

Tachamos con 8 la linea de BUS DE DATOS para indicar ques on 8 patitas.
Bus de control es solo una linea saliendo de las cajas con RD WR y yendo a una linea de WR y RD
Para el bus de direcciones, escribimos los numeros que se extiende, por ej en este ejercicio A19 a A0
Dejamos separadas las lineas que requieren recibir los datos de manera especificas, como se ve en el ejercicio donde solo necesito las ultimas 2 para denotar como debe ocurrir la conexion, y las otras las dejamos separadas para que solo se tomen en el caso correcto.
En el ejemplo, vemos como A29 y A28 son los que se mantienen en cada IC y por lo tanto se ponen separadas y se usan para definir si entra o no, con NOT y AND