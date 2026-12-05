; ==============================================================================
; Archivo:      Practica4_PasoArgumentosPila.asm
; Materia:      Lenguajes de Interfaz - Unidad 3 (Modularización)
; Descripción:  Demuestra el paso de parámetros mediante la pila (PUSH), el
;               direccionamiento relativo al marco de pila (EBP), la
;               conservación de registros de trabajo (EBX) y la limpieza de
;               parámetros en el procedimiento mediante RET 8.
; ==============================================================================

INCLUDE Irvine32.inc

.data
    msgResultado    BYTE "Suma calculada desde la pila (18 + 24): ", 0
    msgTestigo      BYTE "Valor conservado en EBX tras la llamada: ", 0

.code
; ------------------------------------------------------------------------------
; Procedimiento: main
; Descripción:   Inicializa EBX con un valor testigo, apila dos enteros de
;                32 bits y llama a SumarPorPila.
; ------------------------------------------------------------------------------
main PROC
    mov  ebx, 777               ; Valor testigo para verificar conservación

    ; Colocar argumentos en la pila de derecha a izquierda
    push 24                     ; Segundo argumento -> quedará en [ebp + 12]
    push 18                     ; Primer argumento  -> quedará en [ebp + 8]
    call SumarPorPila           ; Apila dirección de retorno (4 bytes)

    ; Mostrar resultado devuelto en EAX
    mov  edx, OFFSET msgResultado
    call WriteString
    call WriteDec
    call Crlf

    ; Verificar que EBX mantiene su valor original (777)
    mov  edx, OFFSET msgTestigo
    call WriteString
    mov  eax, ebx
    call WriteDec
    call Crlf

    exit
main ENDP

; ------------------------------------------------------------------------------
; Procedimiento: SumarPorPila
; Descripción:   Recupera dos argumentos enteros desde la pila utilizando EBP,
;                calcula su suma en EAX y limpia 8 bytes al retornar.
; Entradas:      [ebp + 8]  = primer sumando (DWORD).
;                [ebp + 12] = segundo sumando (DWORD).
; Salidas:       EAX = suma de ambos argumentos.
; Modifica:      EAX. Conserva EBX y EBP.
; ------------------------------------------------------------------------------
SumarPorPila PROC
    push ebp                    ; Guarda el puntero base anterior
    mov  ebp, esp               ; Establece EBP como referencia fija de pila
    push ebx                    ; Respalda EBX antes de utilizarlo

    mov  eax, [ebp + 8]         ; Obtiene el primer argumento (18)
    mov  ebx, [ebp + 12]        ; Obtiene el segundo argumento (24)
    add  eax, ebx               ; EAX = 18 + 24 = 42

    pop  ebx                    ; Restaura el valor original de EBX (777)
    pop  ebp                    ; Restaura el marco de pila anterior
    ret  8                      ; Retorna y libera los 8 bytes de los argumentos
SumarPorPila ENDP

END main
