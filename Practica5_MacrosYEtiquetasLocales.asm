; ==============================================================================
; Archivo:      Practica5_MacrosYEtiquetasLocales.asm
; Materia:      Lenguajes de Interfaz - Unidad 3 (Modularización)
; Descripción:  Demuestra la definición y expansión de macros en tiempo de
;               ensamblado (MACRO/ENDM), el paso de parámetros y el uso de
;               etiquetas locales (LOCAL) en expansiones múltiples.
; ==============================================================================

INCLUDE Irvine32.inc

; ------------------------------------------------------------------------------
; Macro:       ImprimirCadena
; Descripción: Expande las instrucciones para mostrar una cadena terminada en
;              nulo y realizar un salto de línea en consola.
; Parámetros:  etiquetaTexto - Nombre de la cadena definida en .data.
; ------------------------------------------------------------------------------
ImprimirCadena MACRO etiquetaTexto
    mov  edx, OFFSET etiquetaTexto
    call WriteString
    call Crlf
ENDM

; ------------------------------------------------------------------------------
; Macro:       CalcularProducto
; Descripción: Multiplica dos valores enteros, deja el resultado en EAX y lo
;              imprime en pantalla.
; Parámetros:  factorA - Primer operando (inmediato, registro o memoria).
;              factorB - Segundo operando.
; ------------------------------------------------------------------------------
CalcularProducto MACRO factorA, factorB
    mov  eax, factorA
    imul eax, factorB
    call WriteDec
    call Crlf
ENDM

; ------------------------------------------------------------------------------
; Macro:       EvaluarPositivo
; Descripción: Determina si un número es mayor que cero. Usa LOCAL para que
;              cada expansión genere etiquetas únicas durante el ensamblado.
; Parámetros:  numero - Valor entero a comprobar.
;              salida - Variable donde se almacena 1 (positivo) o 0 (no positivo).
; ------------------------------------------------------------------------------
EvaluarPositivo MACRO numero, salida
    LOCAL esPositivo, finMacro
    mov  eax, numero
    cmp  eax, 0
    jg   esPositivo
    mov  salida, 0
    jmp  finMacro
esPositivo:
    mov  salida, 1
finMacro:
ENDM

.data
    msgBienvenida   BYTE "=== SISTEMA MODULAR DE LABORATORIO (MACROS U3) ===", 0
    msgDespedida    BYTE "=== EJECUCION DE MACROS FINALIZADA ===", 0
    msgProd1        BYTE "Producto 1 (6 x 7): ", 0
    msgProd2        BYTE "Producto 2 (12 x 5): ", 0
    msgEval1        BYTE "Evaluacion de 10 (> 0): ", 0
    msgEval2        BYTE "Evaluacion de -4 (> 0): ", 0

    resultadoEval   DWORD ?

.code
main PROC
    ; Primera expansión de ImprimirCadena
    ImprimirCadena msgBienvenida

    ; Expansiones de CalcularProducto con distintos argumentos
    mov  edx, OFFSET msgProd1
    call WriteString
    CalcularProducto 6, 7           ; Resultado esperado: 42

    mov  edx, OFFSET msgProd2
    call WriteString
    CalcularProducto 12, 5          ; Resultado esperado: 60

    ; Doble expansión de macro con etiquetas LOCAL sin colisión de nombres
    EvaluarPositivo 10, resultadoEval
    mov  edx, OFFSET msgEval1
    call WriteString
    mov  eax, resultadoEval
    call WriteDec
    call Crlf

    EvaluarPositivo -4, resultadoEval
    mov  edx, OFFSET msgEval2
    call WriteString
    mov  eax, resultadoEval
    call WriteDec
    call Crlf

    ; Segunda expansión de ImprimirCadena
    ImprimirCadena msgDespedida

    exit
main ENDP

END main
