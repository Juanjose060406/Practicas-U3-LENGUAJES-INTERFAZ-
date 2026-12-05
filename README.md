# Unidad 3: Modularización en Lenguaje Ensamblador (MASM / Irvine32)

Repositorio con las cinco prácticas correspondientes a la **Unidad 3 (Procedimientos y Macros)** de la materia **Lenguajes de Interfaz**, desarrolladas en ensamblador x86 (MASM) utilizando la biblioteca `Irvine32`.

## Prácticas incluidas (en orden)

### 1. `Practica1_LlamadaProcedimiento.asm`
* **¿Qué hace el programa?** Define el procedimiento `MostrarNotificacion` y lo invoca dos veces desde `main` mediante `CALL` y `RET`, intercalando asignaciones en `EAX` (`15` y `30`) entre llamadas.
* **¿Qué se comprobó al ejecutarlo?** Tras cada llamada a `MostrarNotificacion`, el control regresa exactamente a la instrucción inmediata posterior al `CALL`, imprimiendo en secuencia los mensajes y los valores `15` y `30`.

### 2. `Practica2_PilaLlamadasAnidadas.asm`
* **¿Qué hace el programa?** Ejecuta llamadas anidadas (`main` -> `PrimerNivel` -> `SegundoNivel`) e imprime en formato hexadecimal el contenido de `[ESP]` en cada nivel.
* **¿Qué se comprobó al ejecutarlo?** Cada `CALL` apila una dirección de retorno distinta de 32 bits en la cima de la pila y los retornos (`RET`) se resuelven en orden inverso (LIFO): primero regresa `SegundoNivel` hacia `PrimerNivel` y después `PrimerNivel` hacia `main`.

### 3. `Practica3_ValidarCadenaVacia.asm`
* **¿Qué hace el programa?** Lee una cadena desde teclado con `ReadString` y llama al procedimiento `ValidarCadenaVacia` pasando la dirección del buffer en `ESI` para comprobar si su primer byte es el terminador nulo (`00h`).
* **¿Qué se comprobó al ejecutarlo?** Al presionar Enter sin escribir texto, el procedimiento devuelve `EAX = 0` y reporta entrada vacía; al ingresar texto, devuelve `EAX = 1` y muestra el total de caracteres capturados.

### 4. `Practica4_PasoArgumentosPila.asm`
* **¿Qué hace el programa?** Pasa dos argumentos (`18` y `24`) por la pila mediante `PUSH`, los accede dentro de `SumarPorPila` usando el marco de pila `EBP` (`[ebp+8]` y `[ebp+12]`), respalda `EBX` y libera los parámetros con `RET 8`.
* **¿Qué se comprobó al ejecutarlo?** El procedimiento devuelve la suma correcta (`42`) en `EAX`, limpia los 8 bytes de argumentos de la pila antes de regresar y conserva intacto el valor testigo (`777`) en `EBX`.

### 5. `Practica5_MacrosYEtiquetasLocales.asm`
* **¿Qué hace el programa?** Implementa las macros `ImprimirCadena`, `CalcularProducto` y `EvaluarPositivo` (con directiva `LOCAL`) para expandir código parametrizado durante el ensamblado.
* **¿Qué se comprobó al ejecutarlo?** `CalcularProducto` imprimió `42` (`6 x 7`) y `60` (`12 x 5`), mientras que `EvaluarPositivo` se expandió dos veces (`10` -> `1` y `-4` -> `0`) sin errores de etiquetas duplicadas al ensamblar.
