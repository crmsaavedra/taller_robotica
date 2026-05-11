## Laboratorio Final 5: El Gran Desafío Autónomo
**Objetivo:** Fusión Sensorial. Seguidor de línea con Histéresis y evasión de obstáculos en Pista 5 y 6.

| Criterio a Evaluar | Logrado (4 pts) | Medianamente Logrado (2 pts) | No Logrado (0 pts) |
| :--- | :--- | :--- | :--- |
| **Teoría de Histéresis** | Supera el Jittering implementando 2 umbrales distintos y usando una variable de "estado histórico". | Entiende la zona muerta, pero su implementación lógica tiene fallos que causan vibración menor. | Sigue usando un único umbral estricto, el robot tiembla severamente. |
| **No-Bloqueo de Hardware** | Su código base carece de `while` infinitos o `pausa()` excesivas, permitiendo leer el Sonar constantemente. | Hay pausas que "cegan" brevemente al robot, haciendo que a veces ignore paredes. | El robot se concentra tanto en la línea que se vuelve ciego al entorno 3D. |
| **Fusión Algorítmica** | El `loop()` integra majestuosamente evasión ultrasónica (Prioridad 1) con seguidor de líneas (Prioridad 2). | Los algoritmos compiten entre sí generando pausas o tirones extraños. | Los programas no logran convivir en el mismo código. |
| **Superación de Pista 5 y 6** | Sortea todos los obstáculos y las bifurcaciones ortogonales hasta la meta verde sin asistencia humana. | Supera el 50% del recorrido, pero requiere intervención humana en curvas complejas. | Falla al inicio de las pistas hostiles. |
