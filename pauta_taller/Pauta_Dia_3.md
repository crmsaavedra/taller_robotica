## Laboratorio Final 3: El Gran Premio Asimétrico
**Objetivo:** Seguidor de línea de alta velocidad usando 3 sensores análogos y umbrales de luz en la Pista 3.

| Criterio a Evaluar | Logrado (3 pts) | Medianamente Logrado (2 pts) | No Logrado (0 pts) |
| :--- | :--- | :--- | :--- |
| **Umbral Ambiental** | El equipo calibró empíricamente un valor de "Umbral" en memoria acorde a la iluminación del aula. | Usó un umbral por defecto sin testear el reflejo real de la pista. | No entiende el concepto de lectura análoga (0 a 1023). |
| **Cadenas de Decisión** | Usa eficientemente `if / else if / else` para jerarquizar los sensores (Centro, Izquierda, Derecha). | Usa múltiples `if` separados, lo que genera micro-retrasos o comportamientos conflictivos. | No utiliza cadenas lógicas, el robot solo sabe avanzar. |
| **Control Diferencial** | Las correcciones de trayectoria disminuyen la velocidad de una rueda sin detenerla del todo, generando un giro fluido. | Usa frenados totales (`detenerse()`) para corregir, produciendo un movimiento robótico y lento. | Los motores no responden a las correcciones. |
| **Resistencia a Inercia** | El robot logra dar 3 vueltas completas al riñón asimétrico sin salirse por la tangente en la curva cerrada. | El robot avanza bien en las rectas pero se sale esporádicamente en las curvas cerradas. | El robot se pierde tras el primer metro de pista. |
