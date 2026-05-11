## Laboratorio Final 1: Navegación Ciega en Espiral
**Objetivo:** Recorrer la Pista 1 usando únicamente actuadores de movimiento y control de tiempos (Dead Reckoning).

| Criterio a Evaluar | Logrado (3 pts) | Medianamente Logrado (2 pts) | No Logrado (0 pts) |
| :--- | :--- | :--- | :--- |
| **Sintaxis y Estructura** | Usa correctamente el bloque `setup()` para una ejecución única y todas las instrucciones terminan con `;`. | Usa `setup()` pero tiene errores menores de tipeo (mayúsculas) que retrasaron la compilación. | Escribe el código en `loop()` o presenta constantes errores de sintaxis que impiden compilar. |
| **Calibración de Tiempos** | Los valores en los comandos `pausa()` están ajustados con precisión, evitando que el robot se salga bruscamente. | Logra avanzar, pero los tiempos son imprecisos, requiriendo ayuda manual externa para encauzar el robot. | No comprende la relación entre el tiempo en milisegundos y el desplazamiento físico. |
| **Lógica de Giros** | Usa giros diferenciales asimétricos (`girarDerecha()` o `girarIzquierda()`) de manera coherente para copiar la espiral. | Usa giros bruscos a 90° que desestabilizan el trayecto del robot. | Los motores giran al revés o no logra ejecutar maniobras de giro. |
| **Cumplimiento de la Misión** | IROH llega limpiamente al cuadrante verde central y finaliza el programa usando `finPrograma()`. | IROH llega al centro pero tras varios intentos fallidos o choques. | IROH se sale completamente de la Pista 1 y no alcanza el objetivo. |
