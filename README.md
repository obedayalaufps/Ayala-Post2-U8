# Arquitectura de Computadores - Unidad 8: Post-Contenido 2

## Datos del Estudiante
* **Nombre:** Obed Ayala
* **Institución:** Universidad Francisco de Paula Santander (UFPS)
* **Programa:** Ingeniería de Sistemas
* **Año:** 2026

## Descripción del Laboratorio
Este laboratorio final de la unidad se centra en la implementación de operaciones aritméticas complejas que superan las capacidades básicas de 16 bits del procesador x86. Se desarrollaron soluciones para aritmética de precisión múltiple, corrección decimal (BCD) y una calculadora funcional con conversión de bases.

## Implementación Técnica

### 1. Aritmética de 32 bits (`post2.asm`)
Se implementaron sumas y restas utilizando pares de registros (**DX:AX**) para representar valores de 32 bits. 
* **Suma:** Uso de `ADC` (Add with Carry) para propagar el acarreo de la parte baja hacia la alta.
* **Resta:** Uso de `SBB` (Subtract with Borrow) para gestionar el préstamo de la parte baja en la alta.

### 2. Lógica BCD Empaquetada (`post2b.asm`)
Se demostró el uso de instrucciones de ajuste decimal para realizar cálculos en base 10 real sobre registros binarios.
* **DAA (Decimal Adjust after Addition):** Corrige el resultado de una suma para mantener el formato de dos dígitos decimales por byte.
* **DAS (Decimal Adjust after Subtraction):** Realiza el ajuste tras una resta, asegurando que el resultado sea un valor BCD válido.

### 3. Calculadora de Enteros (`post2c.asm`)
Se construyó una mini calculadora que integra captura de teclado, procesamiento aritmético y visualización de resultados.
* **Conversión:** Se implementaron rutinas para transformar caracteres ASCII a valores binarios y viceversa.
* **Subrutina `imprimirAX`:** Utiliza divisiones sucesivas entre 10 para extraer cada dígito del resultado y mostrarlo en pantalla.

---

## Resultados y Checkpoints

### Checkpoint 1 y 2: Precisión Múltiple
Se validó que el acarreo se propaga correctamente. Al sumar `0xFFFF` + `0x0001` en la parte baja, el registro `AX` vuelve a cero y el acarreo incrementa la parte alta de `0002h` a `0003h`.

| Operación | Registro DX (Alto) | Registro AX (Bajo) | Resultado Esperado |
| :--- | :--- | :--- | :--- |
| **Suma (ADC)** | `0003h` | `0000h` | `00030000h` (196,608) |
| **Resta (SBB)** | `0001h` | `FFFFh` | `0001FFFFh` (131,071) |

![Aritmética 32 bits](capturas/Checkpoint1.png)

### Checkpoint 3 y 4: Ajuste BCD
Se comprobó que sin las instrucciones de ajuste, los resultados binarios no coinciden con la lógica decimal humana.
* **Resultado Suma:** `85` (con DAA) vs `7F` (sin DAA).
* **Resultado Resta:** `45` (con DAS) vs `4B` (sin DAS).

![Resultados BCD](capturas/Checkpoint2.png)

### Checkpoint 5: Calculadora MUL/DIV
Se verificó el funcionamiento con diversos operandos. El programa gestiona correctamente la excepción de **división por cero**, mostrando un mensaje de error en lugar de bloquear el sistema.
* **Ejemplo:** `7 * 8 = 56`.
* **Ejemplo:** `9 / 3 = 3`.

![Ejecución Calculadora](capturas/Checkpoint3.png)

---

## Notas de Desarrollo
* **Palabras Reservadas:** Durante la implementación del programa `post2c.asm`, se identificó que nombres de variables como `pop` generan errores de compilación por ser instrucciones reservadas de la arquitectura. Se optó por usar etiquetas descriptivas como `msgOp` para evitar conflictos con la pila.
* **Gestión de Flags:** Se observó que instrucciones como `INC` y `DEC` no afectan al **Carry Flag**, por lo que para aritmética de precisión múltiple siempre se prefirió el uso de `ADD/SUB` antes de `ADC/SBB`.


