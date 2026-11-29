## Memoria de video VGA

Programar en una linea del procesadores de Intel

El mapa de memoria que se desarrolla para la linea de computadoras intel

A la memoria para estos sistemas se le dan 20 bits (00000 a FFFFF)

Entonces, se tienen 2^20, que es un poco mas de un millon

Asi, podemos decir que genera aproximadamente un mega

Esta fue una idea de IBM, que hacian computadoras muy caras, de pensar en una forma de hacerla mas baratas para hacer lo que serian las PCs

Esas computadoras eran de 640k de RAM, y los de IBM quisieron romper el mercado haciendo un equipo que tenga 100 veces mas memoria y se pudiera usar como una computadora personal.  

Tambien introdujeron la idea de dar las instrucciones para poder armar comprando los materiales, la computadora de IBM, lo que dio espacio a que en el mercado se crearan una gran cantidad de elementos y placas.

Lo que no tuvieron en cuenta es que al dar esa informacion aparecieron empresas competencia que agarraron esa informacion y hicieron computadoras con las mismas caracteristicas y de otra marca.  

Se puede ver que esta dividida en 3 partes.
El 640k de RAM, donde se despliega el programa a ejecutar, no importa si son varios, se almacenan en un espacio de esos 640k, entre 00000 y A0000.
Luego, entre A0000 y B0000 estaba la zona reservada paara el grafico de video, y del B0000 a C0000 el texto de este mismo.  
Por ultimo, en F0000 al FFFFF habia una memoria ROM de BIOS (basic input output system) que es la parte que hace la compatibilidad de una computadora, eran rutinas/programas que permitian controlar distintos dispositivos de esa PC.
Este BIOS permitia la compatibilidad porque todas las computadoras de la empresa venian con este mismo BIOS, que controlaba todo y revisaba que hubiera la compatibilidad necesaria.


Sabemos que necesitamos 20 bits, pero que el microprocesador de ese momento era solo de 16. Para poder tratar con esto, parecido a la maquina de brookshear, ahi los registros eran de 8 bits, pero habia un registro importante, que es el que tenia guardada la informacion de lo que se tenia que hacer, el RI, que tenia 16 bits.



Cada una de las instrucciones se separaban en codigo de segmento y en ip, ambos que por esas epocas debian ser de 16 bits.

Tomemos por ejemplo este codigo: 3AF56 20 bits

CS:IP   3AF5 0 (el 0 era multiplicar por 16)
y a esto se le sumaba el IP
    3AF5 0  CS
   + 000 6  IP
    3AF5 6 (la direccion fisica que quiero)

A estas 2 juntas, el CS, y el PI, se les denominaba direccion logica, y el resultado, la direccion fisica

En la programacion se trabaja con la logica, con el segmento

Cada segmento podia tener hasta 2^16, 64k, esto por las posibilidades del otro segmento, nos da una gran cantidad de posibilidades

Se puede hacer de otras maneras con la direccion logica, por ej:
    3A00 0
     0F5 6
    3AF5 6

Asi, hay una gran cantidad de combinaciones que pueden comenzar de distintas maneras para llegar a esa direccion fisica

Para ir moviendome en las posiciones de memoria, debo ir moviendo y cambiando el ip, ya que el otro, aunque se mueve, lo hace de manera mucho mas lenta.

#### CS

Codigo de Segmento: Es donde va a estar nuestro programa, ya que este se guarda en este segmento, y se va a ir moviendo con el IP. Los datos pueden ser cualquier cosa no relaciionada a mi programa, un dato general, un lugar de memoria donde haya informacion, etc.

#### DS

Para estos, voy a usar el DS: Segmento de Datos
Para este segmento, voy a usar 2 tipos de segmento que lo acompañen similar a la ip, que pueden ser DS:BX o DS:DI, que van a ser los que van cambiando rapidamente, llamados segmentos Offset, que nos indican cuanto se desplazo esa "aguja de minutos" en nuestro reloj

De segmento

- CS: Code segment (donde esta el programa)
- DS: Data segment
- ES: Extra segment puede ser dato o para otra cosa
- SS: Stack segment es donde guardo la pila de mi programa

De proposito general (offset)

- AX: Sirve para muchas cosas y para operaciones matematicas
- BX: Lo que quiera pero fundamentalmente para apuntar a un lugar
- CX: Lo que quiera pero fundamentalmente instrucciones de loop
- DX: Lo puedo usar para cualquier cosa y para apuntar

Ambos grupos son de 16 bits, pero se le agrega algo

AX esta dividido en AhAl Ah es la parte alta de los 16 bits y Al es la parte baja

Si el AX tiene este numero: 0110110101111101
Si tengo esto en AX y llamo a Ah, este va a tener: 01101101
Y el Al: 01111101

Esto se puede aplicar a todos los de proposito general, separando BX en BhBl, CX en ChCl, y DX en DhDl

No se puede aplicar a los de segmento

Esto permite que, cuando nosotros abrimos un programa en la pc, con una memoria vacia y un sistema con 8 instrucciones, no tengo que esperar a todo un ciclo de 64k para poder ver la siguiente instruccion, trabajando mucho mejor con cada segmento

Entonces, si tengo por ejemplo esto:
0345:0100

Hago la suma, y me quedaria la direccion a trabajar
03550.

### Zonas de memoria

En cada zona de memoria va a haber 

#### Espacio ocupado en memoria

b8000 b800:0000

07 es el atributo

|Bl|R|G|B|Br|R|G|B|
 0  0 0 0  0 1 1 1

Esto me dice que iluminacion va a hacer y como
Bl es blinking y br es brightness, y los rgb son los colores de ambos.

En este caso, 

Si estoy con este caso

|A|7|B|40|

Estas 2 letras se pondrian con el codigo ASCII, que serian en este caso 41 y 42.

### Trabajar con DoS (Assembler)

Descargamos el DosBox para emular el DoS.

CLS limpia pantalla.

Si tengo mi programa, lo ejecuto con su nombre.

### Ejemplo

Tengo que hacer un ejercicio random

Si tengo ya el programa instalado, hago el debug dentro de la carpeta debug, y pongo A para que me deje empezar a escribir el codigo como assembler

La parte de adelante es la letra, la parte de atras es el fondo.

Escribir 40 veces la letra A 
de color azúl en fondo rojo.

0100	MOV AX, B800
0103	MOV DS, AX
0105	MOV BX, 0000
0108 	MOV AX, 4141  --> 41=0100 0001=0RGB 0RGB
010B	MOV [BX], AX
010D	INC BX
010E	INC BX
010F	CMP BX, +40
0112	JLE 10B
0114	INT 20