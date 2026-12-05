; ==============================================================================
; Archivo:      Practica1_LlamadaProcedimiento.asm
; Materia:      Lenguajes de Interfaz - Unidad 3 (Modularización)
; Descripción:  Demuestra la creación y reutilización de un procedimiento básico
;               en MASM mediante las instrucciones CALL y RET, comprobando
;               que la ejecución regresa siempre a la instrucción siguiente.
; ==============================================================================

INCLUDE Irvine32.inc

.data
    msgInicio       BYTE "=== INICIO DEL PROGRAMA PRINCIPAL (main) ===", 0
    msgSubrutina    BYTE "  -> Ejecutando tarea dentro de MostrarNotificacion", 0
    msgPaso1        BYTE "[main] Primera llamada completada. EAX = ", 0
    msgPaso2        BYTE "[main] Segunda llamada completada. EAX = ", 0
    msgFin          BYTE "=== FIN DEL PROGRAMA PRINCIPAL ===", 0

.code
; ------------------------------------------------------------------------------
; Procedimiento: main
; Descripción:   Coordina el flujo principal e invoca en dos ocasiones al
;                procedimiento MostrarNotificacion.
; ------------------------------------------------------------------------------
main PROC
    mov  edx, OFFSET msgInicio
    call WriteString
    call Crlf

    ; Primera llamada: guarda dirección de retorno y transfiere control
    call MostrarNotificacion

    ; Instrucción siguiente al primer CALL
    mov  eax, 15
    mov  edx, OFFSET msgPaso1
    call WriteString
    call WriteDec
    call Crlf

    ; Segunda llamada: reutiliza el mismo bloque de instrucciones
    call MostrarNotificacion

    ; Instrucción siguiente al segundo CALL
    mov  eax, 30
    mov  edx, OFFSET msgPaso2
    call WriteString
    call WriteDec
    call Crlf

    mov  edx, OFFSET msgFin
    call WriteString
    call Crlf

    exit
main ENDP

; ------------------------------------------------------------------------------
; Procedimiento: MostrarNotificacion
; Descripción:   Despliega un mensaje informativo en consola y retorna al punto
;                desde donde fue invocado.
; Entradas:      Ninguna.
; Salidas:       Ninguna.
; Modifica:      EDX.
; ------------------------------------------------------------------------------
MostrarNotificacion PROC
    mov  edx, OFFSET msgSubrutina
    call WriteString
    call Crlf
    ret                         ; Recupera de la pila la dirección de retorno
MostrarNotificacion ENDP

END main
