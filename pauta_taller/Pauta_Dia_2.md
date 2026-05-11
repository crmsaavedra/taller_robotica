## Laboratorio Final 2: Evasión de Colisión
**Objetivo:** Navegar en la Pista 2 reaccionando dinámicamente a la presencia del foso negro central utilizando sensores digitales.

| Criterio a Evaluar | Logrado (3 pts) | Medianamente Logrado (2 pts) | No Logrado (0 pts) |
| :--- | :--- | :--- | :--- |
| **Lectura de Sensores** | Almacena correctamente el valor digital de los sensores en variables locales booleanas (`bool`). | Lee los sensores directamente en el `if` de manera desordenada pero funcional. | No logra leer el estado de los sensores infrarrojos. |
| **Estructura Condicional** | Implementa un bloque `if/else` impecable. Entiende que `true` es blanco y `false` es foso negro. | El bloque condicional funciona pero la lógica está invertida o con lógica redundante. | No logra estructurar una bifurcación de decisiones lógicas. |
| **Maniobra Evasiva** | Si el robot toca el borde negro, frena, retrocede inmediatamente y gira para alejarse del peligro. | Frena a tiempo, pero la maniobra de escape es ineficiente y vuelve a caer. | El robot no detecta el cambio de contraste y se desploma en el foso. |
| **Inercia y Velocidades** | Ajusta las velocidades para que el robot alcance a frenar antes de caer por inercia física. | La velocidad es tan alta que a veces el procesador no alcanza a reaccionar a tiempo. | El robot siempre cae porque avanza a velocidad 100% ciega. |
