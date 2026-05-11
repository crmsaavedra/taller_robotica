## Laboratorio Final 4: Callejón de la Decisión
**Objetivo:** Freno de emergencia por ultrasonido, escaneo perimetral con servo y decisión matemática en Pista 4.

| Criterio a Evaluar | Logrado (3 pts) | Medianamente Logrado (2 pts) | No Logrado (0 pts) |
| :--- | :--- | :--- | :--- |
| **Detección Frontal** | Utiliza `leerDistanciaSonar()` para detenerse con precisión absoluta a menos de 15 cm del escombro. | Detecta el escombro, pero el frenado es tardío o frena a una distancia incorrecta. | El robot choca sistemáticamente de frente. |
| **Uso del Servomotor** | Manda a posicionar la cabeza en grados exactos (ej. 45° y 135°) dando la `pausa()` necesaria para el movimiento mecánico. | Gira el servo pero no otorga tiempo mecánico (`pausa()`), por lo que lee mirando al frente. | El radar ultrasónico nunca gira. |
| **Almacenamiento de Variables** | Declara correctamente variables de tipo `int` (`distDer`, `distIzq`) para memorizar temporalmente el entorno. | Lee las distancias pero se sobreescriben o se comparan equivocadamente. | No utiliza la memoria RAM para almacenar datos comparativos. |
| **Evaluación Relacional** | Utiliza el operador lógico Mayor Que (`>`) para comparar rutas y gira automáticamente al lado más despejado. | Logra tomar la decisión matemática pero los ángulos de giro son insuficientes. | El robot siempre gira hacia el lado equivocado o se queda bloqueado. |
