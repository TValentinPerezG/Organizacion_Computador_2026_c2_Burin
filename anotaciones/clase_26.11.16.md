### Ej 18 guia 3
Usar una mascara que voy rotando y veo si es igual o tengo que rotar, asi voy viendo todos los 1s en la dir 201 y sumando la cantidad que luego se enviaria a 200

Para el 19 o el 20 

## ARM

La arquitectura en la que se basan el 95% de procesadores de celulares.
Sus caracteristicas principales es el poco consumo de bateria y la eficiencia energetica
Utiliza .s
Comentarios son con @


### Cargar y traer

ldr y str, para traer elementos desde mis variables/direcciones de datos, y para almacenarlo

ldr @ Load Word
str @ Store Word

### Aritmetica


### ejemplo

Para declarar direcciones de memoria utilizamos variables.

Para cargar y enviar datos, tengo que usar ldr y 

por ejemplo, el primer ejercicio en la guia:
.equ SWI_Exit, 0x11 @ constante, 0x11 termina la ejecucion
.data   @variables

numero1: .word 2
numero2: .word 5
resultado: .word 0

.text @seccion de codigo

.global main @avisa al linker que main es global

main:
    ldr r0, =numero1 @guardo en r= 0 la direccion de numero 1 para direccionamiento directo
    ldr r1, [r0] @ se carga el 2 de numero1 en el r0 con modo de direccionamiento directo
    ldr r0, =numero2
    ldr r2, [r0]
    add r3, r1, r2 @suma r1 + r2 y lo guarda en r3
    ldr ro, =resultado @el r0 tiene la direccion para el resultado
    str r3, [r0] @ en la direccion de resultado guardo lo que hay en r3

    swi Swi_EXIT @salir del programa
    .end