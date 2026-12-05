; ==============================================================================
; Archivo:      Practica2_PilaLlamadasAnidadas.asm
; Materia:      Lenguajes de Interfaz - Unidad 3 (Modularización)
; Descripción:  Inspecciona en hexadecimal el contenido de la cima de la pila
;               ([ESP]) antes y durante llamadas anidadas entre procedimientos
;               para comprobar el almacenamiento y recuperación LIFO de las
;               direcciones de retorno.
; ==============================================================================

INCLUDE Irvine32.inc

.data
    msgMain         BYTE "[main] Direccion en cima de pila [ESP]: ", 0
    msgNivel1       BYTE "  -> [PrimerNivel] Direccion de retorno a main: ", 0
    msgNivel2       BYTE "      -> [SegundoNivel] Direccion de retorno a PrimerNivel: ", 0
    msgRegreso1     BYTE "  <- [PrimerNivel] Control recuperado tras SegundoNivel.", 0
    msgRegresoMain  BYTE "[main] Control recuperado tras PrimerNivel.", 0

.code
; ------------------------------------------------------------------------------
; Procedimiento: main
; Descripción:   Muestra la cima inicial de la pila e inicia la cadena de
;                llamadas anidadas hacia PrimerNivel.
; ------------------------------------------------------------------------------
main PROC
    mov  edx, OFFSET msgMain
    call WriteString
    mov  eax, [esp]             ; Lee el valor actual en la cima de la pila
    call WriteHex
    call Crlf

    call PrimerNivel            ; Apila dirección de retorno hacia main

    mov  edx, OFFSET msgRegresoMain
    call WriteString
    call Crlf

    exit
main ENDP

; ------------------------------------------------------------------------------
; Procedimiento: PrimerNivel
; Descripción:   Muestra su dirección de retorno hacia main (ubicada en [ESP])
;                y llama de forma anidada a SegundoNivel.
; Entradas:      Ninguna.
; Salidas:       Ninguna.
; Modifica:      EAX, EDX.
; ------------------------------------------------------------------------------
PrimerNivel PROC
    mov  edx, OFFSET msgNivel1
    call WriteString
    mov  eax, [esp]             ; Dirección de retorno hacia main
    call WriteHex
    call Crlf

    call SegundoNivel           ; Apila dirección de retorno hacia PrimerNivel

    mov  edx, OFFSET msgRegreso1
    call WriteString
    call Crlf
    ret                         ; Regresa a main
PrimerNivel ENDP

; ------------------------------------------------------------------------------
; Procedimiento: SegundoNivel
; Descripción:   Muestra su dirección de retorno hacia PrimerNivel y retorna.
; Entradas:      Ninguna.
; Salidas:       Ninguna.
; Modifica:      EAX, EDX.
; ------------------------------------------------------------------------------
SegundoNivel PROC
    mov  edx, OFFSET msgNivel2
    call WriteString
    mov  eax, [esp]             ; Dirección de retorno hacia PrimerNivel
    call WriteHex
    call Crlf
    ret                         ; Regresa primero a PrimerNivel (orden LIFO)
SegundoNivel ENDP

END main
