; ==============================================================================
; Archivo:      Practica3_ValidarCadenaVacia.asm
; Materia:      Lenguajes de Interfaz - Unidad 3 (Modularización)
; Descripción:  Captura una cadena de texto por teclado y utiliza un
;               procedimiento modular (ValidarCadenaVacia) que recibe la
;               dirección del buffer en ESI y devuelve un código de estado en
;               EAX (1 = cadena con datos, 0 = cadena vacía).
; ==============================================================================

INCLUDE Irvine32.inc

.data
    bufferTexto     BYTE 60 DUP(0)
    msgSolicitar    BYTE "Escriba un texto (o presione Enter para dejar vacio): ", 0
    msgEsVacia      BYTE "Resultado: Entrada vacia detectada (EAX = 0).", 0
    msgConDatos     BYTE "Resultado: Entrada valida detectada (EAX = 1). Caracteres: ", 0

.code
; ------------------------------------------------------------------------------
; Procedimiento: main
; Descripción:   Solicita la entrada al usuario, llama a ValidarCadenaVacia y
;                evalúa el código de estado devuelto en EAX.
; ------------------------------------------------------------------------------
main PROC
    ; 1. Solicitar y capturar cadena
    mov  edx, OFFSET msgSolicitar
    call WriteString

    mov  edx, OFFSET bufferTexto
    mov  ecx, SIZEOF bufferTexto
    call ReadString             ; Guarda en EAX la cantidad de caracteres leídos
    mov  ebx, eax               ; Respalda longitud capturada en EBX

    ; 2. Preparar argumento en ESI y llamar al procedimiento validador
    mov  esi, OFFSET bufferTexto
    call ValidarCadenaVacia

    ; 3. Comprobar el estado retornado en EAX
    test eax, eax
    jz   mostrarVacia

    mov  edx, OFFSET msgConDatos
    call WriteString
    mov  eax, ebx
    call WriteDec
    call Crlf
    jmp  terminar

mostrarVacia:
    mov  edx, OFFSET msgEsVacia
    call WriteString
    call Crlf

terminar:
    exit
main ENDP

; ------------------------------------------------------------------------------
; Procedimiento: ValidarCadenaVacia
; Descripción:   Verifica si el primer byte de la cadena apuntada por ESI
;                corresponde al terminador nulo (00h).
; Entradas:      ESI = dirección inicial de la cadena en memoria.
; Salidas:       EAX = 1 si contiene al menos un carácter; EAX = 0 si está vacía.
; Modifica:      EAX y banderas. Conserva ESI.
; ------------------------------------------------------------------------------
ValidarCadenaVacia PROC
    cmp  BYTE PTR [esi], 0      ; Comprueba si el primer carácter es 00h
    je   cadenaVacia

    mov  eax, 1                 ; Estado: entrada no vacía
    ret

cadenaVacia:
    mov  eax, 0                 ; Estado: entrada vacía
    ret
ValidarCadenaVacia ENDP

END main
