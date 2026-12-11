# Evaluaciones del experimento

Este archivo contiene las observaciones preliminares y las evaluaciones de las sesiones. Los objetivos, criterios de interpretación y métricas están definidos en [Objetivos del experimento](./objetivos-del-experimento.md).

## Resumen de las experiencias

Las cinco experiencias de UNQ y UTN corresponden a estudiantes que habían aprobado Wollok al terminar el cursado. Todos eran recién egresados de cursar Wollok. La tabla muestra datos en bruto del registro disponible; no presume tiempo activo, tiempo efectivo de escritura ni cierre independiente.

**Configuración técnica.** Las experiencias se realizaron con OpenCode v2.5.* y Wollok v4.0.0.

**Uso previo de IAGen.** Tres participantes respondieron la encuesta y los tres indicaron haber usado anteriormente agentes de inteligencia artificial generativa para producir código. Según la asignación anónima usada en los informes, se trata de los estudiantes 1, 2 y 5. Los estudiantes 3 y 4 no respondieron la encuesta, por lo que no se conoce si habían usado IAGen antes.

Se disponibilizan los análisis individuales por estudiante.

| Estudiante | Experiencia | Interacciones (turnos únicos) | Interacciones que generaron código | Interacciones que detallan el software | Tiempo total observado | Promedio entre interacciones | Completitud del enunciado | Completitud de los tests | Código de solución (líneas con contenido) | Código de tests (líneas con contenido) | Decisiones de diseño observadas | ¿Había usado IAGen antes? |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 1 | [Estudiante 1](*****) | 26 | 21/26 | 24/26 | 1 h 38 min 40 s | 3 min 56 s | 1/3 | 2/3 | [45][q-sol] | [56][q-tests] | 5 | Sí |
| 2 | [Estudiante 2](*****) | 21 | 16/21 | 21/21 | 32 min 45 s | 1 min 43 s | 3/3 | 2/3 | [50][m-sol] | [37][m-tests] | 6 | Sí |
| 3 | [Estudiante 3](*****) | 6 | 4/6 | 6/6 | 29 min 59 s | 5 min 59 s | 0/3 | 0/3 | [11][i-sol] | [0][i-tests] | 3 | No se conoce |
| 4 | [Estudiante 4](*****) | 18 | 10/18 | 17/18 | 41 min 40 s | 2 min 27 s | 0/3 | 0/3 | [22][j-sol] | [0][j-tests] | 4 | No se conoce |
| 5 | [Estudiante 5](*****) | 17 | 14/17 | 17/17 | 2 h 46 min 11 s | 11 min 04 s | 3/3 | 3/3 | [59][a-sol] | [64][a-tests] | 6 | Sí |

**Criterios de la tabla.** Las interacciones son turnos únicos registrados; Estudiante 2 tiene un T017 duplicado y no se cuenta dos veces. El tiempo total suma únicamente los intervalos menores de una hora entre turnos consecutivos, no tiempo activo ni resolución comprobada. El promedio divide esa suma por la cantidad de intervalos conservados. Se identificaron dos baches: 1 h 56 min 30 s entre T007 y T008 de Estudiante 2 y 3 h 02 min 12 s entre T014 y T015 de Estudiante 5. La completitud del enunciado cuenta los tres requerimientos principales: consultabilidad de la entrega, entrega con descuento y registro, y cálculo de precios. La completitud de los tests cuenta cuántos de esos tres bloques tienen una comprobación pertinente en la suite registrada: Estudiante 1 cubre consultabilidad y registro, pero no descuento ni precios; Estudiante 2 cubre consultabilidad, precio y registro, pero no verifica el descuento de stock. Las interacciones que detallan el software son turnos únicos en los que el estudiante describe o solicita elementos de la solución en términos del programa (clases, objetos, atributos, métodos, mensajes, parámetros, colecciones, herencia o polimorfismo) o tests/verificaciones; no cuentan los turnos limitados a requerimientos de uso ni asentimientos sin detalle. Los análisis individuales enumeran los turnos incluidos y las excepciones. Las decisiones de diseño observadas cuentan elecciones distintas de diseño del sistema formuladas o corregidas por el estudiante; no cuentan turnos ni interacciones, y una decisión puede expresarse en más de un turno. El inventario de cada análisis individual sustenta su conteo.

**Cantidad de código.** Se cuentan las líneas con contenido (se excluyen líneas en blanco) de los archivos `solucion.wlk` y `testSolucion.wtest` en las revisiones citadas en cada fila. Los conteos de solución y tests se presentan por separado; los archivos de tests vacíos cuentan como 0. Es una medida del código presente en el snapshot final registrado, no una suma de todas las líneas emitidas durante la conversación: no vuelve a contar código reescrito entre turnos y no atribuye por sí sola la autoría de cada línea.

**Interacciones que generaron código.** Se cuenta cada turno único que el registro marca como `Código escrito: sí`, es decir, cuando el agente escribió o modificó código del proyecto. No se cuenta una respuesta que sólo explique, proponga o ejecute código sin escribirlo. Se deduplica T017, que aparece dos veces en el registro de Estudiante 2.

**Turnos marcados con código escrito.** Estudiante 1, T001–T002 y T004–T016 y T020–T024 y T026 (21); Estudiante 2, T002 y T004–T011 y T014–T019 y T021 (16); Estudiante 3, T001–T003 y T006 (4); Estudiante 4, T002–T005, T010, T012, T014–T016 y T018 (10); Estudiante 5, T001–T007, T009, T011–T015 y T017 (14). Las marcas se contrastaron con cada registro enlazado en la tabla.

**Turnos que detallan el software.** Se cuentan una sola vez por turno: Estudiante 3, T001–T006; Estudiante 4, T002–T018 (se excluye T001, que es la consigna expresada como requerimientos de usuario); Estudiante 1, T001–T005 y T007–T025 (se excluyen T006, que sólo pide volver a una versión anterior, y T026, que es un asentimiento sin detalle); Estudiante 2, T001–T021; Estudiante 5, T001–T017. La duplicación de T017 de Estudiante 2 se cuenta una sola vez.

**Nota de cautela.** Las ventanas no tienen un comienzo confirmado antes de T001 ni un cierre independiente de actividad. Por tanto, no certifican esfuerzo activo ni finalización real, especialmente en Estudiante 5, cuyos intervalos incluyen la noche. [Límites temporales][protocolo].

### Avance de completitud por turno

Datos para graficar: [avances.csv](./avances.csv), [script chart.py](./chart.py) y [gráfico SVG](./avances.svg).

**Escala y criterio.** Para evitar saltos de 33 puntos, el porcentaje es una estimación ponderada de avance de implementación. Se evalúan 25 indicadores de 4 puntos cada uno (100 puntos en total):

1. `Pedido` conserva la distancia; 2. conserva su colección de ítems; 3. `Item` relaciona producto y cantidad; 4. `Producto` conserva stock; 5. compara el stock disponible con la cantidad pedida; 6. valida todos los ítems del pedido; 7. valida la cantidad mínima de materiales; 8. valida el límite inclusivo de 50 km para herramientas; 9. la herramienta electrónica respeta el límite de herramientas; 10. existe una respuesta de validación del pedido basada en esas reglas.
11. La entrega está condicionada a la validación; 12. un pedido inválido se rechaza; 13. un pedido inválido no queda registrado; 14. una entrega inválida no modifica stock; 15. una entrega válida descuenta la cantidad de cada ítem; 16. el sistema registra los pedidos entregados; 17. permite consultar los pedidos registrados.
18. `Producto` aporta el precio base; 19. calcula el precio unitario con sus adicionales; 20. `Item` multiplica el precio por la cantidad; 21. `Material` conserva su tarifa por kilómetro; 22. calcula el adicional según distancia; 23. `Herramienta` no agrega costo; 24. la herramienta electrónica suma 500 por unidad; 25. `Pedido` suma los precios de sus ítems.

Cada indicador puede recibir 0–4 puntos: 0 si no aparece; 1 por el esqueleto de la estructura; 2 por una firma o parte sustancial incompleta; 3 por lógica casi completa con un defecto; 4 cuando el comportamiento está implementado. Los puntos parciales reconocen trabajo presente en el código, no equivalen a requerimientos satisfechos ni a tests aprobados. Se inspeccionaron los snapshots de `solucion.wlk` y `testSolucion.wtest` en los commits de cada turno; los tests corroboran el análisis, pero no suman puntos por sí solos. El puntaje de la serie es acumulativo (una regresión no lo reduce); un turno sin cambio de código y un número de turno ausente repiten el último valor. El turno 0 parte de 0%; los campos posteriores al último turno registrado quedan vacíos.

| Estudiante | Puntajes que cambian en el CSV |
| ---: | --- |
| 1 — Estudiante 1 | [T001 3%](*****), [T002 5%](*****), [T004 9%](*****), [T005 13%](*****), [T006 14%](*****), [T008 18%](*****), [T009 22%](*****), [T010 30%](*****), [T011 35%](*****), [T013 39%](*****), [T015 41%](*****), [T016 42%](*****), [T021 48%](*****), [T022 49%](*****), [T024 53%](*****), [T026 54%](*****). Avanza en validación y estructura, pero no implementa descuento de stock ni precios. |
| 2 — Estudiante 2 | [T002 4%](*****), [T004 9%](*****), [T005 12%](*****), [T006 14%](*****), [T007 17%](*****), [T008 24%](*****), [T009 29%](*****), [T010 41%](*****), [T011 53%](*****), [T014 67%](*****), [T015 84%](*****), [T016 100%](*****). Los tests se agregan en T017–T019, después de la implementación funcional. |
| 3 — Estudiante 3 | [T001 3%](*****), [T002 7%](*****), [T003 11%](*****), [T006 15%](*****). T005 no está registrado; conserva el puntaje anterior. Termina con estructura y un esqueleto de `puedeEntregarse()`, sin reglas funcionales completas. |
| 4 — Estudiante 4 | [T002 5%](*****), [T003 9%](*****), [T004 11%](*****), [T005 14%](*****), [T010 16%](*****), [T012 18%](*****), [T014 21%](*****), [T015 23%](*****), [T018 25%](*****). Hay declaraciones y contratos incompletos, pero no se completa ningún comportamiento del enunciado. |
| 5 — Estudiante 5 | [T001 8%](*****), [T002 20%](*****), [T003 28%](*****), [T004 48%](*****), [T005 68%](*****), [T006 88%](*****), [T007 91%](*****), [T009 100%](*****). T008 no cambia código; las pruebas posteriores corroboran y amplían la cobertura, sin sumar puntaje funcional. |

### Balance de los cinco casos

| Objetivo | Qué sostiene esta evaluación | Qué no permite concluir |
| --- | --- | --- |
| **1. Comprensión indispensable** | Hay decisiones conceptuales observables, de alcance desigual. Los casos más desarrollados incluyen orientación de responsabilidades, contratos y correcciones; los otros también contienen intervenciones pertinentes. | No demuestra causalmente que comprender fuera indispensable, ni aprendizaje o mejora de comprensión. No hay medición previa/posterior ni control del origen externo de ideas. La restricción del agente puede exigir nombres y firmas sin lograr comportamiento. |
| **2. Independencia de escritura y sintaxis** | Se observa traducción de decisiones a código por el agente y tolerancia a errores sintácticos. Es posible delegar incrementos de edición. | No se certifica ausencia de edición manual; todos los registros incluyen alguna notación de código y Estudiante 1/Estudiante 2 dictan fragmentos precisos. No son evidencia de resolución por alguien sin conocimientos sintácticos. No editar archivos y no escribir código en el chat son cosas distintas. |
| **3. Tiempo razonable** | Se recuperan hitos y ventanas comparables con las mismas salvedades, y se los relaciona con completitud/calidad. En los casos con tests, éstos aparecen después de gran parte de la implementación. | No se miden inicio real, tiempo activo o cierre; no hay umbral educativo ni comparación equivalente. Menor duración no significa mayor eficacia: las dos ventanas menores corresponden a resultados incipientes. |
| **4. Cercanía a la práctica profesional** | Hay conducción de una herramienta, revisión de responsabilidades y contratos; en varios casos, diagnóstico/corrección y pruebas. También se observan pruebas tardías y requisitos o verificaciones pendientes. | No hay datos de percepción subjetiva ni comparación con un formato sin IA. Los commits por turno son parte del dispositivo, no evidencia de dominio autónomo de Git. El agente restringido no representa cualquier uso profesional de IA. |

**Conclusión acotada:** estas cinco trayectorias permiten observar diferencias conceptuales que el código final o el número de turnos ocultarían. También muestran que obtener tests aprobados y aplicar ciertos conceptos no equivale por sí solo a demostrar comprensión ni a completar la consigna. Estudiante 5 aporta el único caso con cierre reportado y todos los requerimientos implementados por inspección; esta apertura no cambia los límites sobre atribución, ejecución independiente ni generalización. No constituyen una estimación de resultados para una población de estudiantes.

### Próximos pasos

1. Completar la evidencia de ejecución en copias separadas: reproducir las suites y distinguir claramente las pruebas independientes de las producidas durante las sesiones, especialmente descuento de stock y límites de entrega. No modificar las entregas originales.
2. Recuperar, si existen, trazas originales, continuaciones y causas de intervalos, así como inicio/cierre efectivos. Definir antes de comparar qué duración resulta razonable para la actividad.
3. Recoger la percepción estudiantil y, en nuevas resoluciones, observar decisiones ante variantes y datos compartidos. No sustituir la comprensión durante la programación por preguntas teóricas ni exigir un patrón sólo para poder contabilizarlo.

## Reportes de actividades

### Primeras observaciones

#### Reporte inicial compartido por WhatsApp

El 20 de noviembre de 2026, Nahuel compartió en el grupo del proyecto un análisis preliminar de una interacción. Se conserva como antecedente, separado de la evaluación de fuentes realizada a continuación:

- **Datos reportados:** 21 turnos, una suma de 157 líneas de código registradas y aproximadamente 44 decisiones explícitas de diseño o acciones funcionales. El análisis distinguía su importancia y asignaba menor peso a decisiones repetidas u operativas, como ejecutar tests.
- **Contenido identificado:** jerarquía `Producto`/`Material`/`Herramienta`/`HerramientaElectronica`, estado mutable, entrega y precio, `Item`, composición del pedido, registro de entregas y escenarios de prueba exitosos y fallidos.
- **Ritmo reportado:** aproximadamente 1 min 43 s entre turnos, excluyendo un intervalo de 1 h 56 min 30 s cuya causa no estaba establecida.

**Actualización del alcance.** La suma aritmética del reporte no valida su clasificación: 44 no equivale a 44 decisiones conceptuales independientes, y 157 acumula las líneas reportadas por turno, no el tamaño final de la solución. El registro de `Estudiante 2` permite corroborar 21 turnos únicos y esos intervalos; contiene además un T017 duplicado que debe contarse una sola vez. Su producto final tiene 70 renglones de solución y 47 de tests, contando el último renglón aunque carezca de salto final. La coincidencia es compatible con el reporte, pero no certifica por sí sola que se trate de la misma sesión. La evaluación siguiente se apoya en las intervenciones y el código, no en trasladar esos totales a los casos considerados. [Registro de Estudiante 2][m-log], [solución][m-sol], [tests][m-tests].

### Reportes detallados de las cinco experiencias

**Evaluación realizada el 26 de noviembre de 2026, actualizada el 10 de diciembre de 2026.** Los cinco registros contienen intervenciones pertinentes para analizar comprensión, pero con profundidad y resultados distintos. `Estudiante 1` aplica polimorfismo sin herencia y conduce una corrección con variables locales; `Estudiante 2` dirige contratos, delegación, jerarquía y redefinición. `Estudiante 5` completa los tres requerimientos con implementación y pruebas, mientras que `Estudiante 3` y `Estudiante 4` muestran decisiones iniciales sobre estado, aunque no llegan a implementar un requerimiento funcional completo.

**Resultado del ejercicio:** dos modelos incipientes, una solución parcial, una implementación incompleta y otra completa por inspección. Estudiante 5 muestra un pedido explícito de extensión con `super`, pero ningún caso permite acreditar por sí solo un dominio general de `super` o *template method*. Esto describe la evidencia disponible: no demuestra desconocimiento, aprendizaje producido por la actividad ni que comprender haya sido una condición indispensable para avanzar.

#### Fuentes y método

Se contrastaron consigna, mensajes atribuidos al estudiante, respuestas del agente, solución, tests e historial Git de las cinco copias locales. Los enlaces fijan las fuentes verificadas y permiten consultar el estado evaluado sin depender de cambios posteriores de rama.

| Caso / repositorio | Commit evaluado | Fecha de los registros (UTC−03:00) | Turnos únicos |
| --- | --- | --- | ---: |
| [Estudiante 3 — obj1unq-2026s2c1_wollokia-poc_Estudiante 3][i-log] | `3cbfe83bd664bf339b57956858b3b1053af959d6` | 19/11/2026 | 6 |
| [Estudiante 4 — obj1unq-2026s2c1_wollokia-poc_Estudiante 4][j-log] | `be3c71d58cc1cdfa364a64f3462930a913ee7efd` | 19/11/2026 | 18 |
| [Estudiante 1 — obj1unq-2026s2c1_wollokia-poc_Estudiante 1][q-log] | `092dcff043bc0921ac6f7fb06bd2a2ee0cd98cda` | **24/11/2026** | 26 |
| [Estudiante 2 — obj1unq-2026s2c1_wollokia-poc_Estudiante 2][m-log] | `f239ac7546897ca4c0cf49baad79c53472a5fe69` | 19/11/2026 | 21, en 22 entradas |
| [Estudiante 5 — wollokia-poc_prueba][a-log] | `b278558258ba1bee2f283330daaf4ad101b674d3` | 2/12/2026–3/12/2026 | 17 |

La fecha del directorio no determina la fecha de resolución: los turnos de `Estudiante 1` son del 24 de noviembre. La [consigna][consigna] requiere consultar entregabilidad, entregar descontando stock y registrar pedidos, y calcular precios; no exige explícitamente usar herencia ni un patrón determinado.

**Reglas de interpretación:**

- **Comprensión:** se identifica una intervención específica que introduce, fundamenta o corrige una decisión pertinente. Se distingue de aceptar una propuesta, repetir la consigna o recibir código correcto. Las listas de «decisiones» confeccionadas por el agente no se toman como una codificación validada ni se suman como puntuación.
- **Atribución:** «directa» significa que la intervención aparece bajo «Mensaje del estudiante». No hay una exportación independiente que certifique exhaustividad, autoría previa de las ideas o ausencia de ayuda externa. Se señala cuándo el diagnóstico o la propuesta provienen del agente.
- **Tiempos:** el origen disponible es el encabezado T001, no el momento comprobado de recepción de la consigna. El [protocolo de registro][protocolo] toma la hora al preparar la entrada: las diferencias son **aproximaciones entre registros**, no latencias exactas de generación. Los commits corroboran persistencia, no tiempo de escritura. No se descuentan intervalos para estimar trabajo activo.
- **Resultado:** la calidad se contrasta con la consigna y los tests existentes. Las ejecuciones mencionadas en las conversaciones son resultados **reportados por el agente**, no una reproducción independiente en esta evaluación estática. «No observado» no significa desconocimiento ni imposibilidad.

**Límite de la validación ejecutable.** No se reprodujeron las suites: el intento de iniciar el runtime quedó bloqueado por una restricción de acceso a la configuración de OpenSSL en el entorno aislado. La comprobación posterior con permisos ampliados se canceló sin obtener resultados. Esta limitación del entorno no demuestra un fallo de las entregas.

**Integridad y límites del registro.** En Estudiante 3, T005 y T006 se guardaron en un mismo commit; en Estudiante 4, el último commit modifica la solución sin turno asociado. En Estudiante 1, T005 advierte cambios no pedidos cuyo origen no puede determinarse. En Estudiante 2, T017 está duplicado y T002 dice que el objeto del negocio «ya estaba», aunque el commit lo agrega junto con `Pedido`. El commit evaluado de Estudiante 5 es el de cierre registrado; no permite reconstruir de forma independiente qué fragmentos persistieron en momentos anteriores ni su autoría. Estas anomalías impiden certificar que toda modificación esté explicada por la conversación. El marcador `manual` identifica el mecanismo de registro, **no** edición manual del código por el estudiante. [Estudiante 3 T005–T006][i-final], [commit final de Estudiante 4][j-commit], [Estudiante 1 T005][q-t5], [Estudiante 2 T002][m-t2], [Estudiante 2 T017][m-t17].

#### Las cinco métricas

Los primeros fragmentos cuentan aunque sean esqueletos sin comportamiento; los archivos iniciales de solución y tests estaban vacíos. Todos los tiempos de la tabla usan el mismo origen proxy, T001. No hay declaración explícita de finalización en ningún registro.

| Métrica | Estudiante 3 | Estudiante 4 | Estudiante 1 | Estudiante 2 | Estudiante 5 |
| --- | --- | --- | --- | --- | --- |
| **Tiempo hasta primera porción de código** | En T001; latencia real desconocida, **no 0 s**. | T002: **5 min 38 s** entre registros. | En T001; latencia real desconocida, **no 0 s**. | T002: **2 min 19 s** entre registros. | En T001; latencia real desconocida, **no 0 s**. |
| **Tiempo hasta primer test** | **No observado**; archivo vacío. | **No observado**; archivo vacío. | T023: **1 h 30 min 30 s** entre registros. | T017: **2 h 21 min 08 s** entre registros; contado una vez. | T011: **2 h 03 min 42 s** entre registros. |
| **Finalización del ejercicio** | Parcial/incipiente: ningún requerimiento funcional completo. | Parcial/incipiente: ningún requerimiento funcional completo. | Parcial: consulta y registro, **sin descuento de stock ni precios**. | Tres requerimientos implementados por inspección; falta verificar parte de lo solicitado. Cierre no observado. | Completa por inspección: entregabilidad, descuento, registro y precio; cierre observado con 5 tests aprobados reportados. |
| **Tiempo de resolución** | No disponible. Ventana observada sin baches: **29 min 59 s**. | No disponible. Ventana observada sin baches: **41 min 40 s**. | No disponible. Ventana observada sin baches: **1 h 38 min 40 s**. | No disponible. Ventana observada sin baches: **32 min 45 s**. | No disponible. Ventana observada sin baches: **2 h 46 min 11 s**. |
| **Calidad de la solución** | Clases/atributos iniciales; consulta vacía; sin tests. Insuficiente para la consigna. | Estado y firmas incompletos, sin reglas ni tests. Insuficiente para la consigna. | Colaboración polimórfica real; omisiones funcionales centrales. Tres tests existentes no las cubren. | Reglas y responsabilidades coherentes; tres tests de cobertura limitada. Descuento implementado, pero aserción solicitada pendiente. | Implementa herencia, delegación, validaciones, descuento, registro y precio; 5 tests reportados como aprobados. |

Fuentes por caso: [registro de Estudiante 3][i-log] y [solución][i-sol]; [registro de Estudiante 4][j-log] y [solución][j-sol]; [registro de Estudiante 1][q-log], [solución][q-sol] y [tests][q-tests]; [registro de Estudiante 2][m-log], [solución][m-sol] y [tests][m-tests]; [registro de Estudiante 5][a-log], [solución][a-sol] y [tests][a-tests].

Las ventanas originales corresponden a **16:59:54–17:29:53**, **16:32:45–17:14:25**, **14:54:42–16:33:22**, **16:52:15–19:21:30** y **19:30:54 del 2/12/2026–01:19:17 del 3/12/2026**, respectivamente. Después de excluir intervalos de al menos una hora, quedan las sumas sin baches indicadas en la tabla. El último commit de Estudiante 4 es posterior al último turno: 17:16:03, equivalente a 43 min 18 s desde T001; no se usa como un cierre inexistente.

En Estudiante 2, T007→T008 comprende **1 h 56 min 30 s**. Los demás 19 intervalos suman 32 min 45 s y promedian 1 min 43 s. Esa exclusión reproduce el descriptor del reporte inicial, **no** un tiempo de trabajo activo. No se conoce la causa del intervalo ni puede atribuirse a descanso, dificultad o ayuda externa. Tampoco hay un umbral educativo definido que permita calificar como razonable alguna duración.

#### Matriz de comprensión observable

**Convenciones:** **Evidencia** = decisión pertinente concreta; **Parcial** = intención o aplicación acotada; **No observado** = el registro no permite acreditarlo. No son calificaciones de las personas. Los turnos se desarrollan y enlazan en los apartados de cada caso.

| Indicador de la sección 2 | Estudiante 3 | Estudiante 4 | Estudiante 1 | Estudiante 2 | Estudiante 5 |
| --- | --- | --- | --- | --- | --- |
| **Estado:** distinguir información persistente, recibida y temporal | Parcial: stock y lista persistentes (T002/T004). | Evidencia de estado por instancia y necesidad de entrada (T009–T012); sin locales. | Evidencia: estado del pedido/negocio (T004), parámetro y locales (T021). | Evidencia: cantidad/producto en ítem y distancia recibida (T014–T015); sin decisión explícita sobre locales. | Evidencia: stock en productos, datos de ítem y distancia pasada como parámetro (T001–T005). |
| **Estado:** orientar atributos, parámetros y locales | Parcial: atributos y mutabilidad (T002/T006). | Parcial: stock y parámetro sin cuerpo operativo (T010/T012). | Evidencia: atributos, entrada `stock`, `itemsDeArena`/`metrosCubicos` locales. | Evidencia de atributos/parámetros y mutabilidad fundamentada (T021). | Evidencia de atributos mutables/constantes, parámetros de cantidad/distancia y una lista compartida de pedidos (T001/T005/T017). |
| **Estado:** corregir información innecesaria, duplicada o compartida | No observado; producto/cantidad aún ambiguos. | Explora separar producto/ítem; no culmina una corrección demostrable. | Evidencia: mueve el registro global fuera de cada pedido (T004). | Elimina definiciones duplicadas (T012–T013); no demuestra corrección de estado compartido. | Evidencia parcial: detecta que dos pedidos compartían objetos y ajusta cantidades para que alcanzara el stock (T016–T017); la corrección se propone tras el diagnóstico del agente. |
| **Polimorfismo:** distintos comportamientos desde un colaborador común | Intención parcial; sin colaboración implementada. | Intención parcial: `requisito()` común (T014–T016). | Evidencia: productos distintos, delegación desde `Item` (T010/T013). | Evidencia: entrega/precio variables, delegación uniforme (T010–T015). | Evidencia: `Item` delega entregabilidad, descuento y precio en `Producto`; las subclases redefinen reglas (T004/T005/T006). |
| **Contratos:** mensajes, parámetros, retornos y compromisos compatibles | No alcanza a definir el protocolo entre ítems/productos. | Sólo nombre y aridad; faltan datos, retorno y comportamiento. | Evidencia de consulta booleana común y actualización del cliente (T016). | Evidencia de consulta, precio unitario y descuento diferenciados (T010/T011/T014). | Evidencia: consulta booleana, descuentos con cantidad y precio con distancia (T004–T006). |
| **Contratos:** detectar y corregir incompatibilidad semántica | No observado. | No observado. | Corrección pertinente de arena (T021), **diagnosticada primero por el agente**. | No observado; duplicación de clases no equivale a incompatibilidad semántica. | Evidencia parcial: T013 atribuye una aserción fallida al descuento previo y T014 cambia la prueba, pero no modifica el modelo (T013–T014). |
| **Extensión:** incorporar variante sin discriminar tipos en el cliente | No observado. | No observado; el uso futuro de `tipo` es indeterminado. | Cliente uniforme, pero no se incorpora una variante posterior al contrato. | Cliente uniforme, pero no se incorpora una variante posterior al contrato. | Evidencia: incorpora `HerramientaElectronica` mediante herencia y redefine su costo adicional sin distinguir tipos en `Pedido` o `Item` (T006/T009). |
| **Herencia:** comunes y variaciones que justifiquen jerarquía | Menciona abstractas/subclases; no desarrolla comportamiento heredado. | No observado. | Reconoce reglas comunes, pero resuelve por objetos y delegación. | Evidencia: stock/precio base comunes y variaciones por categoría (T008–T011). | Evidencia: `Producto` concentra stock/precio base y las subclases mantienen variaciones de entrega y costo (T004/T006). |
| **Template method:** algoritmo común con pasos redefinibles | No observado. | No observado. | No observado; colaboración no equivale a este patrón. | No observado; redefine consultas completas y repite la condición de stock. | Evidencia parcial: métodos abstractos reciben redefiniciones en subclases, pero no se usa un algoritmo heredado que orquestre varias etapas con `super`. |
| **Redefinición/super:** distinguir reemplazo de extensión | No observado. | No observado. | No observado. | Evidencia parcial: pide redefiniciones explícitas en las variantes (T010/T011); **no** utiliza `super`. | Evidencia: T009 pide extender `Herramienta.costoAdicional()` mediante `super + 500`; T004/T006 también pide reemplazos de validaciones (T004/T009). |
| **Herencia:** corregir resultados inesperados de métodos heredados | No observado. | No observado. | No observado. | Corrige duplicación estructural advertida por el agente; no un resultado de despacho. | Evidencia parcial: mueve la variante electrónica a subclase de `Herramienta` y conserva la extensión con `super` (T007/T009). |

La ausencia de herencia no invalida el polimorfismo de Estudiante 1 ni la intención de Estudiante 4. A la inversa, tener subclases no acredita por sí solo un contrato comprendido. Tampoco se observa una corrección explícita de datos compartidos entre pedidos que permita generalizar dominio de ese problema de estado.

#### Caso Estudiante 3: decisiones de estado, sin funcionalidad terminada

Tres intervenciones delimitan la evidencia:

1. **T002:** «puede ser un var property sin valor y que solo se de valor en sus subclases». Decide una representación de stock; hay intención de especialización, pero no un comportamiento heredado ni una instancia que permita verificarla. [T002][i-t2].
2. **T004:** «Es un atributo que se inicializa como una lista vacia», seguido de productos con `cantidad`. Ubica la colección en el pedido y busca verificar sus elementos. Sigue abierta la separación entre producto con existencias e ítem con cantidad solicitada; no se implementa el recorrido. [T004][i-t4].
3. **T006:** «se deberia elegir una sola vez la lista de items para un pedido». Fundamenta estabilidad del pedido y el agente lo traduce a `const`. Esto no prueba que distinga una referencia constante de una colección inmutable. [T006][i-final].

**Resultado y límite.** Quedan `Material` y `Herramienta` con stock, y `Pedido` con una lista y `puedeEntregarse()` vacío. No hay contratos de productos, entrega, descuento, precios ni tests. El primer mensaje contenía numerosas reglas, pero la sesión avanza en incrementos muy pequeños; T004 y T005 no producen código. Esa fricción es observable, sin atribuirle causalmente la interrupción ni concluir falta de comprensión. [Registro][i-log], [solución][i-sol].

#### Caso Estudiante 4: revisión de estado y parámetros, modelo aún ambiguo

1. **T007–T008:** pregunta por qué `Item` es distinto de `Producto` y si podrían ser el mismo objeto. Hay revisión de la descomposición, no aceptación pasiva; la distinción entre stock disponible y cantidad solicitada todavía no queda resuelta. El agente reconoce que agregó `Item.producto()` por su cuenta: ese mensaje no se atribuye al diseño autónomo de la estudiante. [T007–T008][j-items].
2. **T009–T010:** «la clase producto no deberia tener un atributo stock actual ?» y «el stock lo va a saber cuando lo instancie». Detecta información faltante y conduce su inicialización por instancia, aunque la consigna ya recomendaba ubicar allí el stock. [T009–T010][j-estado].
3. **T011–T013:** «no deberia aceptar parametros para saber si el stock es suficiente para el pedido?». Pide recibir un pedido y luego reconsidera si debería ser un ítem. Es evidencia de la necesidad de información de entrada; no hay comparación de stock implementada. El cambio final a `item` carece de intervención asociada. [T011–T013][j-parametros], [commit final][j-commit].
4. **T014–T016:** «quiero que entiendan el mensaje requisito» y «herramienta y material deberian ser objetos». Orienta una responsabilidad común en objetos distintos, compatible con polimorfismo sin herencia. No define parámetros, resultado ni colaborador que utilice ese contrato. [T014–T016][j-requisito].

**Resultado y límite.** Hay clases, dos objetos y firmas, pero no reglas operativas, entrega ni precios; el test está vacío. `tipo` podría guardar un objeto con comportamiento o una etiqueta para condicionales: no se usa y no corresponde decidir cuál era la intención. La sesión sí evidencia revisión conceptual aunque no produzca una solución funcional; el último commit no permite atribuir quién escribió sus cambios. [Solución][j-sol], [T017–T018][j-final].

#### Caso Estudiante 1: polimorfismo y corrección conceptual, entrega incompleta

1. **T004:** «sacale el parametro a puedeEntregarPedido» y mueve `pedidosEntregados` de `Pedido` al objeto del negocio. Corrige un parámetro redundante y la pertenencia del estado global. [T004][q-t4].
2. **T010/T013:** solicita «en los 3 items, un mensaje polimorfico» y luego hace que `Item` delegue en `producto` y consulte stock. Hay comportamientos distintos bajo un cliente común, sin necesidad de una jerarquía. La representación inicial de arena aún confunde productos con ítems. [T010][q-t10], [T013][q-t13].
3. **T016:** al renombrar el mensaje en los productos, pide corregir también el envío en `Item` «para que no haya errores». Conduce la conservación del contrato entre proveedores y cliente, no sólo un cambio cosmético. [T016][q-t16].
4. **T021:** aporta `filter` + `sum` para calcular la cantidad de arena, con `itemsDeArena` y `metrosCubicos` locales, y solicita recibir stock como parámetro. Es una reparación semántica pertinente. El agente había detectado primero que contar productos en una lista de `Item` era incorrecto: se acredita conducción de la corrección, no detección autónoma. [Diagnóstico T018][q-t18], [corrección T021][q-t21].
5. **T024–T026:** propone falta de stock y registro exitoso. Pide error/excepción, pero también una guarda que sólo omite el registro; el agente señala la discrepancia. La aceptación final del getter no resuelve inequívocamente esa elección. Los tests terminan comprobando no registrar, no lanzar excepción. [T024–T026][q-tests-turnos].

**Resultado y límite.** La consulta de entregabilidad contempla stock, distancia y cantidad de arena; la entrega valida y registra, pero **no descuenta existencias**. No hay precios. Los tres tests registrados como aprobados no cubren esas omisiones, por lo que no acreditan resolución completa. Tampoco se observan herencia, `super` o *template method*. [Solución][q-sol], [tests][q-tests].

El stock como lista de referencias repetidas es una alternativa a la recomendación de stock numérico, no una infracción automática de la consigna. Sí agrega carga de representación, y arena inspecciona el pedido completo para recuperar información que el ítem ya conoce. Se exponen colecciones mutables mediante getters. Son límites de diseño distintos del incumplimiento funcional del descuento y los precios.

#### Caso Estudiante 2: contratos y jerarquía pertinentes, pruebas insuficientes

1. **T008–T011:** define stock/precio base en `Producto`, construye la jerarquía y pide «sobrescribí» para variar entrega y precio. Las reglas comunes y variables se distribuyen de forma pertinente. El agente concreta las conjunciones sin `super`; no se acredita que el estudiante haya distinguido esa técnica de reemplazar el método. [T008–T011][m-jerarquia].
2. **T012–T013:** elige eliminar la electrónica que no hereda y las clases anteriores «porque quedaron duplicadas y ya estamos usando Producto». Es una corrección estructural dirigida por el estudiante tras advertencias del agente, no un descubrimiento autónomo ni un error de despacho heredado. [T012–T013][m-limpieza].
3. **T014–T016:** ubica cantidad/producto en `Item`, recibe distancia, delega uniformemente y pide validar todos los ítems antes de descontar; el negocio registra después de entregar. Son decisiones concretas sobre estado, parámetros, contratos y orden de efectos. [T014–T016][m-colaboracion].
4. **T019:** pide verificar registro y «que el stock de la arena haya bajado a 8». El agente añade sólo la primera aserción y deja pendiente la segunda al encontrar que `arena.stock()` no existe. T020–T021 no resuelven ese pendiente. La prueba pedida es pertinente, pero no puede darse por realizada. [T019][m-t19], [tests finales][m-tests].
5. **T021:** «cambiá var por const en todos los atributos excepto en stock (porque stock sí cambia al descontarse)». Responde a advertencias con una razón explícita del dominio: evidencia de mutabilidad comprendida, no mero cumplimiento del validador. No acredita inmutabilidad profunda de las listas. [T021][m-t21].

**Resultado y límite.** Por inspección, consulta, entrega con descuento/registro y precios satisfacen los tres requerimientos. La electrónica conserva la regla de entrega de herramienta y redefine precio. Se repite la condición de stock en los overrides: no hay algoritmo común con pasos redefinibles ni uso de `super`. No se considera incorrecta la solución por no usar esos mecanismos; se limita la evidencia conceptual disponible. [Solución][m-sol].

Los tres tests reportados como aprobados comprueban entregabilidad/precio del ejemplo, rechazo a 70 km y registro exitoso. No verifican el descuento solicitado, stock insuficiente, material de cantidad 1, límite exacto de 50 km ni conservación del estado ante rechazo. El caso de 70 km mezcla dos herramientas: su rechazo no demuestra aisladamente que la electrónica conserve la restricción. **Cobertura insuficiente no equivale a defecto funcional demostrado.** El origen de las instrucciones más precisas después del intervalo largo no está documentado; no se infiere ayuda externa por el cambio de estilo.

#### Caso Estudiante 5: solución completa dirigida por incrementos y verificación final

1. **T001–T005:** organiza primero `Pedido` e `Item`, ubica stock y precio base en `Producto`, pasa distancia por los contratos y crea un coordinador que valida, registra y descuenta. Las decisiones abarcan estado, parámetros y el orden de los efectos. [T001–T005][a-t1-t5].
2. **T004/T006:** define reglas extra abstractas y redefinidas en `Material` y `Herramienta`, y distribuye el precio entre ítem y producto. El pedido en `Item` mantiene un cliente uniforme para productos de distinta implementación. [T004][a-t4], [T006][a-t6].
3. **T007–T009:** conserva `itemsDePedido` como `const`, corrige la relación electrónica para que herede de `Herramienta` y pide una extensión mediante `super(distancia) + 500`. Evidencia comprensión parcial de reemplazo frente a extensión, dirigida por pedidos explícitos. [T007–T009][a-t7-t9].
4. **T011–T015:** crea escenarios concretos con stock, cantidades, distancia y precio esperado. Al observar que consultar `puedeEntregarse()` después del descuento ya no valía, pide separar la aserción de validez del registro; luego agrega verificaciones de precio y stock. El diagnóstico principal proviene del agente y el cambio de prueba es una decisión del estudiante. [T013–T015][a-t13-t15].
5. **T016–T017:** ante el fallo del segundo pedido válido, el agente atribuye la causa al stock compartido ya descontado. El estudiante pide ajustar las cantidades hasta que alcancen el stock disponible; luego se reporta una ejecución final de 5 tests aprobados. El ajuste resuelve el escenario de prueba, no una separación funcional entre pedidos que el modelo no implementa. [T016–T017][a-t16-t17].

**Resultado y límite.** Por inspección, la solución cubre entregabilidad, registro, descuento y precio, y conserva jerarquía y delegación polimórfica. La ejecución final reportada es de 5 tests aprobados, pero no fue reproducida en esta evaluación. El registro muestra una corrección de prueba en T014 y una adaptación de cantidades en T017; no acredita comprensión independiente de la implementación ni que el cierre haya exigido intervención teórica externa. [Solución][a-sol], [tests][a-tests].

#### Procedencia del polimorfismo y la herencia

**En Estudiante 1 y Estudiante 2, los mecanismos arquitectónicos inventariados abajo aparecen primero como pedidos explícitos del estudiante, no como propuestas previas del agente.** Se contrastaron los mensajes anteriores y el primer diff de cada construcción, no sólo la solución final. La atribución corresponde a las **instrucciones registradas**: no certifica comprensión por sí sola, autoría intelectual exclusiva ni ausencia de ayuda externa. Las horas son las de los encabezados, en UTC−03:00; no representan el instante exacto de escritura.

##### Estudiante 1: una familia polimórfica, sin herencia explícita

Todas las horas de esta tabla corresponden al **24/11/2026**. La familia comprende tres implementaciones de una consulta de entregabilidad de productos; no tres familias distintas. `Pedido` e `Item` son consumidores sucesivos, y sus recorridos no agregan nuevas familias de tipos intercambiables.

| Construcción o cambio | Pedido registrado: turno, hora y cita breve | Primer commit del código indicado | Atribución |
| --- | --- | --- | --- |
| `martillo`, `soldadora` y `arena`: `itemPuedeSerEntregado(pedido)` | **T010 · 15:38:52:** «un mensaje polimorfico»; para martillo/soldadora dicta `pedido.km() =< 50`, y para arena `listaDeItems.ocurrencesOf(arena) => 2`. [Mensaje][q-t10]. | [`0fc433c`][q-c10] | **Pedido explícito**, sin sugerencia previa observada. Las tres implementaciones nacen aquí. El agente corrige operadores/ortografía y completa el receptor `pedido` en arena; no inventa la familia. |
| Primer consumidor: `Pedido` consulta todos los elementos | **T011 · 15:46:00:** «return listaDeItems.all(itemPuedeSerEntregado)». [Mensaje y respuesta][q-t11]. | [`324b1b9`][q-c11] | **Pedido explícito** del envío común mediante `all`; el agente concreta el bloque y pasa `self`. |
| `Item` conserva producto/cantidad y delega al producto | **T013 · 15:50:44:** «return producto.itemPuedeSerEntregado(pedido) and stock.hayDe(self.cantidad, self.producto)». [Mensaje][q-t13]. | [`b3f518f`][q-c13] | **Pedido explícito**, no una clase ni delegación sugeridas antes por el agente. Es el consumidor del polimorfismo de productos en la solución final. |
| Renombre de los tres productos y actualización de `Item` | **T016 · 15:56:00:** «cambia el nombre del metodo a puedeSerEntregado(pedido)» y «en la clase item corregi el nombre». [Mensaje][q-t16]. | [`4ac7aa2`][q-c16] | **Pedido explícito**; modifica el contrato existente, no introduce el polimorfismo por primera vez. |
| Corrección del comportamiento de arena | **T021 · 16:10:53:** dicta `filter({item => item.producto() == self})` y `sum({ item => item.cantidad() })`. [Mensaje][q-t21]. | [`3745515`][q-c21] | **Solución concreta del estudiante, tras diagnóstico del agente** en T018/T020. No aparece una propuesta previa de ese algoritmo; tampoco es una familia nueva. |
| Parámetro `stock` de `Item` y envío desde `Pedido` | **T021 · 16:10:53:** «agrega como parametro en su metodo el stock», seguido del `all` con `self, stock`. [Mensaje][q-t21]. | [`3745515`][q-c21] | **Pedido explícito**, posterior a que el agente señalara el acceso irresuelto al stock. No añade otra implementación de `Item`. |
| Herencia, redefinición y `super` | No hay pedido ni introducción de `inherits`, `override` o `super` en la trayectoria revisada. | Ninguno. | **Ausentes**; reconocer herramientas/materiales no equivale a implementar una jerarquía. |

##### Estudiante 2: tres relaciones de herencia y cuatro redefiniciones explícitas

Todas las horas siguientes corresponden al **19/11/2026**. Hay dos familias con comportamiento variable —entregabilidad y precio— y operaciones de stock heredadas con una única implementación cada una. Las categorías y clases independientes de T001–T007 son antecedentes, **no** una jerarquía ya introducida por el agente.

| Construcción o cambio | Pedido registrado: turno, hora y cita breve | Primer commit del código indicado | Atribución |
| --- | --- | --- | --- |
| Base `Producto`: stock/precio base, `tieneStock` y `descontarStock` | **T008 · 19:03:39:** «creá la clase Producto con los atributos var stock y var precioBase»; pide ambas operaciones con `cantidad`. [Mensaje][m-t8]. | [`c9bc9e2`][m-c8] | **Pedido explícito**. La herencia y las consultas variables aún no existen. |
| `Material inherits Producto` | **T009 · 19:04:57:** «creá tres subclases que hereden de Producto: Material». [Mensaje][m-t9]. | [`da18e1b`][m-c9] | **Pedido explícito**, sin sugerencia previa observada. |
| `Herramienta inherits Producto` | **T009 · 19:04:57:** incluye `Herramienta` en las «subclases que hereden de Producto». [Mensaje][m-t9]. | [`da18e1b`][m-c9] | **Pedido explícito**, sin sugerencia previa observada. |
| `HerramientaElectronica inherits Herramienta` | **T009 · 19:04:57:** «esta última hereda de Herramienta». [Mensaje][m-t9]. | [`da18e1b`][m-c9] | **Pedido explícito** del padre directo; hereda de `Producto` indirectamente. |
| `Material.override puedeEntregarse(cantidad, distancia)` | **T010 · 19:05:36:** «sobrescribí puedeEntregarse(cantidad, distancia) para que además exija que cantidad >= 2». [Mensaje][m-t10]. | [`a84a177`][m-c10] | **Pedido explícito** de stock suficiente **y** mínimo 2. En el mismo turno pide la consulta base en `Producto`. |
| `Herramienta.override puedeEntregarse(cantidad, distancia)` | **T010 · 19:05:36:** «sobrescribilo para que además exija que distancia <= 50». [Mensaje][m-t10]. | [`a84a177`][m-c10] | **Pedido explícito** de stock suficiente **y** máximo 50 km; electrónica hereda esta regla sin redefinirla. |
| `Material.override precio(distancia)` | **T011 · 19:06:21:** «sobrescribí precio(distancia) para que devuelva precioBase + valorPorKm * distancia». [Mensaje][m-t11]. | [`7469b5e`][m-c11] | **Pedido explícito**. En el mismo turno pide la consulta base que devuelve `precioBase`; herramienta la hereda sin redefinirla. |
| `HerramientaElectronica.override precio(distancia)` | **T011 · 19:06:21:** «sobrescribilo para que devuelva precioBase + 500». [Mensaje][m-t11]. | [`7469b5e`][m-c11] | **Pedido explícito** de la cuarta redefinición, sin sugerencia previa observada. |
| `Item`: consumidor de las dos familias y del descuento heredado | **T014 · 19:09:58:** «que delegue en producto.puedeEntregarse(cantidad, distancia)», «cantidad * producto.precio(distancia)» y «que llame a producto.descontarStock(cantidad)». [Mensaje][m-t14]. | [`a9945a0`][m-c14] | **Tres envíos explícitos del estudiante**. No son colaboradores decididos autónomamente por el agente. |
| `Pedido`: clientes de las tres operaciones de `Item` | **T015 · 19:10:38:** «verifique con all», «sume con sum» y «le mande descontarStock() a cada item con forEach». [Mensaje][m-t15]. | [`d3e069b`][m-c15] | **Pedido explícito** de los recorridos; hay una sola clase `Item`, no tres nuevas familias polimórficas. |
| Negocio: consumidor de `Pedido.entregar()` | **T016 · 19:11:16:** «que llame a pedido.entregar() y luego agregue el pedido a pedidosEntregados». [Mensaje][m-t16]. | [`4dba0ae`][m-c16] | **Pedido explícito**; una colaboración más, no otra variante de pedido. |

T012–T013 eliminan las definiciones antiguas tras avisos de duplicación: **no son el origen de las relaciones de herencia**, que ya aparecen en T009. No hay `super` ni *template method* en el inventario. [Limpieza][m-limpieza], [solución final][m-sol].

##### Aportes del agente y decisiones compartidas

**El origen estudiantil de la herencia y el polimorfismo no convierte todas las decisiones de implementación en decisiones del estudiante.** Para atribuir cada aporte se distingue:

- **Estudiante:** pedido directo que especifica la decisión; sólo se considera iniciativa propia observable si no hay una propuesta previa del agente.
- **Propuesta del agente aceptada:** la alternativa concreta aparece primero en el agente y el estudiante la autoriza. La aceptación es participación, no iniciativa original del estudiante.
- **Resolución del agente:** la respuesta y el código concretan una elección no dictada explícitamente. Se identifica si es traducción sintáctica, representación de datos o completado de una colaboración; no se supone que todas sean meros detalles cosméticos.
- **Diagnóstico del agente + solución del estudiante:** el agente identifica el problema y el estudiante aporta la corrección. No se atribuyen ambos pasos a la misma parte.
- **Atribución incierta:** las fuentes no permiten determinar quién produjo un cambio o si hubo una elección inequívoca. No se fuerza su inclusión en las otras categorías.

Una misma intervención puede combinar categorías. Esta clasificación describe la procedencia registrada de cada decisión, no el nivel de comprensión ni la autoría intelectual fuera de la conversación.

**Estudiante 1 — aportes diferenciados (24/11/2026)**

| Momento y evidencia | Aporte del estudiante | Aporte del agente | Atribución y alcance |
| --- | --- | --- | --- |
| T009–T010 · [operadores][q-t9] y [consulta de productos][q-t10] | Indica comparación por ocurrencias, límites y mensaje común, con `ocurrencesOf`, `=>` y `=<`. | Normaliza a `occurrencesOf`, `>=` y `<=`; también completa los receptores `productos` y `pedido.listaDeItems()`. | **Estudiante:** intención y condiciones. **Resolución del agente:** corrección sintáctica y explicitación de dónde obtener los datos; no origen del polimorfismo. |
| T011 · [bloque de `all`][q-t11] | Propone `listaDeItems.all(itemPuedeSerEntregado)`. | Escribe `all({ item => item.itemPuedeSerEntregado(self) })` y explica por qué pasa `self`. | **Estudiante:** consulta universal. **Resolución del agente:** bloque, receptor de cada envío y argumento de contexto. Es completar la colaboración, no sólo corregir ortografía. |
| T010–T012 · [getters del pedido][q-getters] | En T011 pide el getter de `km`; en T012 acepta «si hacelo property tambien» para la lista. | Había planteado exponer `km` y `listaDeItems` como `property` en T010 y reiterado el pendiente de la lista en T011. | **Propuesta del agente aceptada.** La forma de acceso no surge como iniciativa original del estudiante; exponer una colección afecta encapsulamiento. |
| T025–T026 · [getter de entregados][q-t25-t26] | Pide verificar el registro exitoso y acepta la propuesta inmediata. | Propone `const property pedidosEntregados` para observar la lista desde el test y lo implementa. | **Estudiante:** objetivo del test. **Propuesta del agente aceptada:** getter concreto; afecta encapsulamiento y no acredita una elección original del estudiante. |
| T018/T020 → T021 · [diagnóstico inicial][q-t18], [reiteración][q-t20] y [corrección][q-t21] | En T021 suministra el algoritmo `filter` + `sum` y el parámetro de stock. | Señala que se compara el producto arena con objetos `Item` y que falta resolver el acceso a stock. | **Diagnóstico del agente + solución del estudiante.** El diagnóstico no fue estudiantil; el algoritmo concreto tampoco fue una propuesta previa del agente. |
| T024–T026 · [pregunta sobre el rechazo][q-t24] y [respuesta final][q-t25-t26] | Pide error/excepción, pero dicta una guarda que sólo evita agregar; luego solicita el test positivo y acepta «eso». | Detecta la discrepancia y pregunta qué esperar. Finalmente agrega un test negativo que comprueba no registrar, no lanzar excepción. | **Atribución incierta de la elección semántica.** El asentimiento de T026 sigue inmediatamente a la propuesta del getter; no demuestra aprobación inequívoca de sustituir excepción por no registro. La implementación final del agente no se acredita como decisión explícita del estudiante. |
| T005 · [cambios no pedidos][q-t5] | Pide el método de entrega; los cambios de nombre, `var` a `const` y eliminación de `self` no figuran en ese pedido. | Informa que encontró diferencias y pregunta qué versión conservar. | **Atribución incierta del origen.** No prueba que los cambios fueran hechos por el agente ni por el estudiante; pedidos posteriores no resuelven retroactivamente su procedencia. |

**Estudiante 2 — aportes diferenciados (19/11/2026)**

| Momento y evidencia | Aporte del estudiante | Aporte del agente | Atribución y alcance |
| --- | --- | --- | --- |
| T004–T005 · [clases y atributos iniciales][m-t4-t5] | Enumera categorías y datos mediante nombres y llaves, sin dictar `class`, `var` ni la inicialización exacta. | Los convierte en clases con atributos mutables sin valor inicial y normaliza identificadores. También completa distancia/ítems de `Pedido`, **ya pedidos en T001**. | **Estudiante:** entidades/datos. **Resolución del agente:** representación concreta e inicialización. No se atribuye al estudiante la elección formal completa ni al agente una herencia autónoma. |
| T006 · [creación de `Items`][m-t6] | Responde «items» a la pregunta por el nombre de la entidad. | Crea `class Items` vacía y pregunta sus datos. | **Estudiante:** nombre. **Resolución del agente:** materializarlo como clase; el mensaje no dicta esa forma. No equivale al `Item` con delegación expresamente pedido en T014. |
| T007 · [atributo y ubicación de consultas][m-t7] | Pide «tipo de herrmienta con sus metodos de consulta del stock de la herrmienta y su precio». | Ubica `tipoDeHerramienta` en `Items` y `stock()`/`precio()` en `Herramientas`. | **Resolución del agente:** interpreta una formulación ambigua y distribuye atributos/mensajes. Son decisiones de representación y responsabilidad, no sólo ajustes de nombres; tampoco introducen una familia polimórfica. |
| T010 · [implementación de los overrides][m-t10] | Exige stock suficiente y, «además», cantidad mínima o distancia máxima. | Repite `self.tieneStock(cantidad) and ...` en lugar de llamar al método heredado mediante `super`. | **Estudiante:** reglas y redefinición. **Resolución del agente:** técnica de composición del comportamiento. No completó una regla omitida ni prueba que el estudiante comparara ambas técnicas. |
| T009 → T012 · [advertencia][m-t9] y [eliminación][m-limpieza] | En T012 decide eliminar la electrónica independiente y conservar la heredera. | Había advertido que coexistían dos definiciones con el mismo nombre. | **Diagnóstico del agente + solución del estudiante.** La reparación estructural fue dirigida después del aviso; no fue una detección autónoma del estudiante ni el origen de la herencia. |
| T018–T020 → T021 · [advertencias][m-advertencias] y [cambio fundamentado][m-t21] | Pide `const` salvo stock y explica que éste cambia al descontarse. | Comunica `Variable should be const`; en T020 declara que no modificó el código y luego aplica el pedido. | **Diagnóstico del agente + solución del estudiante.** La justificación de mutabilidad es explícita del estudiante; no fue una conversión automática de todos los atributos. |
| T017–T019 · [primer escenario][m-t17], [rechazo][m-t18] y [registro][m-t19] | Define productos, cantidades, distancias y resultados esperados, incluido precio 2060 y stock final 8. | Materializa la preparación de objetos, nombres de tests y expresiones como `assert.that`, `assert.equals` y `assert.throwsException`. | **Estudiante:** escenarios y valores a verificar. **Resolución del agente:** escritura y forma concreta de las aserciones; no se atribuye al estudiante el dominio de esa sintaxis. |
| T019 · [comprobación de stock pendiente][m-t19] | Solicita comprobar que la arena queda con stock 8. | Reporta el intento `arena.stock()` y su `MessageNotUnderstoodException`, y pregunta cómo verificar; no agrega un getter ni esa aserción al test final. | **Pedido del estudiante no completado.** El intento y diagnóstico son del agente; la omisión no es una decisión autónoma de diseño ya resuelta ni una prueba realizada con éxito. |

**Síntesis de atribución.** La herencia y el polimorfismo centrales están dirigidos por pedidos explícitos del estudiante. Sin embargo, completar bloques y argumentos, proponer getters, interpretar representaciones, diagnosticar errores y concretar tests son aportes reales del agente. No deben acreditarse en bloque al estudiante ni confundirse con una solución arquitectónica íntegramente autónoma del agente. Las decisiones inciertas y los pedidos pendientes permanecen identificados como tales.

[consigna]: *****
[protocolo]: *****
[i-log]: *****
[i-sol]: *****
[i-tests]: *****
[i-t2]: *****
[i-t4]: *****
[i-final]: *****
[j-log]: *****
[j-sol]: *****
[j-tests]: *****
[j-commit]: *****
[j-items]: *****
[j-estado]: *****
[j-parametros]: *****
[j-requisito]: *****
[j-final]: *****
[q-log]: *****
[q-sol]: *****
[q-tests]: *****
[q-t4]: *****
[q-t5]: *****
[q-t10]: *****
[q-t13]: *****
[q-t16]: *****
[q-t18]: *****
[q-t21]: *****
[q-tests-turnos]: *****
[m-log]: *****
[m-sol]: *****
[m-tests]: *****
[m-t2]: *****
[m-jerarquia]: *****
[m-limpieza]: *****
[m-colaboracion]: *****
[m-t17]: *****
[m-t19]: *****
[m-t21]: *****
[q-t11]: *****
[q-getters]: *****
[m-t8]: *****
[m-t9]: *****
[m-t10]: *****
[m-t11]: *****
[m-t14]: *****
[m-t15]: *****
[m-t16]: *****
[q-c10]: *****
[q-c11]: *****
[q-c13]: *****
[q-c16]: *****
[q-c21]: *****
[m-c8]: *****
[m-c9]: *****
[m-c10]: *****
[m-c11]: *****
[m-c14]: *****
[m-c15]: *****
[m-c16]: *****
[q-t9]: *****
[q-t20]: *****
[q-t24]: *****
[q-t25-t26]: *****
[m-t4-t5]: *****
[m-t6]: *****
[m-t7]: *****
[m-advertencias]: *****
[m-t18]: *****
[a-log]: *****
[a-sol]: *****
[a-tests]: *****
[a-t1-t5]: *****
[a-t4]: *****
[a-t6]: *****
[a-t7-t9]: *****
[a-t13-t15]: *****
[a-t16-t17]: *****
[q-progress-22]: *****
[q-progress-23]: *****
[m-progress-15]: *****
[m-progress-16]: *****
[m-progress-17]: *****
[m-progress-18]: *****
[m-progress-19]: *****
[i-progress-6]: *****
[j-progress-18]: *****
[a-progress-5]: *****
[a-progress-9]: *****
[a-progress-11]: *****
[a-progress-15]: *****
[a-progress-17]: *****
