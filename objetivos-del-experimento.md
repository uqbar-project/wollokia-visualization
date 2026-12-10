# Experimento: resolución de ejercicios de Wollok con un agente de programación

El experimento propone que el estudiante resuelva un ejercicio de programación en Wollok interactuando con un agente de programación. El estudiante conduce la resolución y puede delegar la escritura del código. Se observa tanto la solución como el proceso de interacción, sin incorporar preguntas teóricas como instancia de evaluación.

## Objetivos

### 1. Objetivos del experimento

1. **Comprensión indispensable.** Que resolver el ejercicio requiera comprender y aplicar conceptos del paradigma de objetos y nociones propias de la programación, aun cuando la generación del código se delegue al agente.
2. **Independencia de la escritura y la sintaxis.** Que sea posible resolver el ejercicio sin escribir código manualmente ni conocer la sintaxis de Wollok.
3. **Tiempo razonable.** Que el tiempo necesario para resolver el ejercicio sea razonable para el contexto educativo en el que se realiza.
4. **Cercanía a la práctica profesional.** Que la experiencia de programar se acerque a la práctica profesional y que el estudiante la perciba así, en comparación con un formato que prohíbe el uso de IA. Interesan tanto las características observables del trabajo como la experiencia subjetiva del estudiante.

### 2. Comprensión observable durante la resolución

La comprensión se busca en las decisiones que el estudiante toma mientras programa e interactúa con el agente: qué solicita, qué propuestas acepta o corrige, cómo interpreta los resultados y cómo orienta las modificaciones. No se exige que use terminología técnica si sus intervenciones muestran una aplicación pertinente de los conceptos.

#### Modelado del estado y alcance de las variables

Observar si el estudiante:

- Distingue qué información debe conservar un objeto, cuál debe recibir como parámetro y cuál sólo se necesita durante una operación.
- Orienta al agente para representar esa información mediante variables de instancia, parámetros o variables locales, según corresponda.
- Detecta y conduce la corrección de problemas derivados de conservar estado innecesario, duplicar información o compartir datos que deberían ser independientes.

La evidencia está en cómo organiza y corrige el manejo de la información, no en que enumere los alcances disponibles.

#### Polimorfismo y contratos

Observar si el estudiante:

- Reconoce objetos con comportamientos diferentes que deben poder utilizarse desde un mismo colaborador.
- Orienta la solución hacia objetos que respondan a los mensajes requeridos, con parámetros, valores de retorno y compromisos de comportamiento compatibles.
- Detecta incompatibilidades de comportamiento aunque los métodos tengan el mismo nombre, y solicita ajustes que preserven el contrato esperado.
- Al incorporar una variante, conserva el uso del contrato común en lugar de agregar distinciones por tipo de objeto en el colaborador que los utiliza, cuando ese contrato permite resolver la variación.

#### Herencia, redefinición y `super`

Observar si el estudiante:

- Identifica comportamientos comunes y variaciones que justifican una estructura de herencia, en lugar de utilizarla únicamente para evitar código repetido.
- Orienta la construcción de un algoritmo común con pasos redefinibles —*template method*— cuando el problema lo requiere.
- Distingue, mediante sus pedidos y correcciones, cuándo necesita reemplazar un comportamiento heredado mediante redefinición y cuándo extenderlo utilizando `super`.
- Detecta y conduce la corrección de resultados inesperados relacionados con la ejecución de métodos heredados o redefinidos.

#### Criterio de interpretación de la evidencia

**Una solución correcta propuesta por el agente no demuestra, por sí sola, comprensión del estudiante.** La evidencia aparece cuando el estudiante introduce una decisión pertinente, identifica un problema, rechaza una propuesta inadecuada o conduce una corrección.

Si el agente resuelve todo y el estudiante sólo acepta los cambios, la comprensión no queda evidenciada; esto no permite concluir que el estudiante no comprenda. El desafío del ejercicio es hacer necesarias sus decisiones para avanzar, no limitarse a observar si obtiene código que funciona.

### 3. Métricas del proceso y del resultado

Estas métricas permiten analizar principalmente el objetivo 3 —un tiempo de resolución razonable—, considerando también si se completa el ejercicio y la calidad de la solución obtenida.

Los tiempos se miden desde el inicio de la resolución, cuando el estudiante dispone de la consigna y comienza a trabajar con el agente.

| Métrica | Qué se registra |
| --- | --- |
| Tiempo hasta la primera porción de código | Tiempo transcurrido hasta que se genera el primer fragmento de código de la solución, más allá del código inicial provisto. |
| Tiempo hasta el primer test | Tiempo transcurrido hasta que se genera el primer test del ejercicio, independientemente de que inicialmente pase o falle. |
| Finalización del ejercicio | Si el estudiante alcanza una solución completa, parcial o no llega a producir una solución. |
| Tiempo de resolución | Tiempo transcurrido hasta que el estudiante da por finalizada la solución. Si no termina, se registra el tiempo observado y se indica que la resolución quedó incompleta. |
| Calidad de la solución | Si la solución satisface la consigna y aplica adecuadamente los conceptos de la materia pertinentes al ejercicio, incluidos los desarrollados en «Comprensión observable durante la resolución». |

La rapidez no se interpreta de manera aislada: generar código temprano o terminar en menos tiempo no implica obtener una solución correcta ni demostrar comprensión. La calidad del resultado se analiza junto con las intervenciones del estudiante observadas durante el proceso.

Las aplicaciones de estos objetivos y criterios se encuentran en [Evaluaciones del experimento](./evaluaciones-del-experimento.md).
