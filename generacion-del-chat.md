# Estructura de los archivos JSON

La landing (`index.html`) lista los estudiantes disponibles. Al seleccionar uno, abre el visor genérico (`chat.html`) con los datos de su conversación. El visor usa `estudiante-1/chat.json` por defecto; para mostrar otro, guardá un JSON con la misma estructura dentro de la carpeta de ese estudiante y abrí `chat.html?datos=estudiante-2/chat.json`.

Los archivos JSON deben estar publicados junto con el visor y servirse por HTTP (por ejemplo, con un servidor local). Abrir `index.html` directamente como archivo puede impedir que el navegador cargue el JSON.

## Campos

El objeto raíz contiene:

| Campo | Tipo | Descripción |
| --- | --- | --- |
| `student` | texto | Nombre o identificador que aparece en el encabezado. |
| `notice` | texto | Aviso que se muestra antes de la conversación. |
| `legend` | lista de textos | Elementos de la leyenda de observables. |
| `links` | lista de objetos | Enlaces del encabezado. Cada objeto tiene `label` y `href`. |
| `footer` | texto | Texto al pie de página. |
| `summary` | objeto | Métricas que aparecen en el listado y encabezado: `observedDuration` (duración observada como texto), `completedRequirements` y `totalRequirements` (enteros). |
| `turns` | lista de objetos | Turnos en el orden en que deben mostrarse. |

Cada turno contiene:

| Campo | Tipo | Descripción |
| --- | --- | --- |
| `number` | texto | Número del turno; se usa texto para conservar ceros iniciales (por ejemplo, `"001"`). |
| `date` | texto | Fecha ISO `AAAA-MM-DD`; se muestra un separador cuando cambia la fecha. |
| `time` | texto | Hora asociada al turno, normalmente `HH:mm`. |
| `duplicate` | texto (opcional) | Etiqueta para registros duplicados, por ejemplo `"registro 1"`. |
| `starred` | booleano (opcional) | Si es `true`, resalta visualmente la burbuja del mensaje del estudiante. |
| `observables` | lista de objetos | Indicadores del mensaje del estudiante. Cada objeto tiene `label` (descripción accesible) e `icon` (emoji o símbolo). Puede ser una lista vacía. |
| `student` | objeto | Mensaje del estudiante: `html` y lista `decisions` con las decisiones de diseño tomadas en ese turno. |
| `agent` | objeto | Respuesta del agente: `html` y lista opcional `observables` con los indicadores del comportamiento del agente. |
| `code` | texto (opcional) | Código escrito en ese turno; se omite si no hay bloque de código. |

Los campos `student.html`, `agent.html` y cada elemento de `student.decisions` admiten fragmentos HTML para conservar párrafos, saltos de línea y formato en línea (por ejemplo, `<p>`, `<br>` y `<code>`). `student.decisions` debe contener solo decisiones de diseño; el código escrito va únicamente en `code`, no repetido en las decisiones. Usá solo HTML confiable: el visor inserta estos campos como HTML. El resto de los textos se presenta como texto plano.

Cada respuesta del agente puede incluir opcionalmente `agent.observables`, una lista de objetos con `label` e `icon`. Usá estos marcadores para observar conductas del agente:

| Ícono | Categoría | Cuándo aplicarlo |
| --- | --- | --- |
| 🛑 | Frena una delegación cognitiva | El agente rechaza decidir por el estudiante cuando el pedido no requiere una decisión sobre el software, o devuelve el planteo a él. |
| 🧭 | Guía el desarrollo | El agente propone opciones, pregunta qué decisión tomar, ordena ideas o divide el trabajo en incrementos definidos por el estudiante. |
| ⚡ | Ayuda por demás | El agente toma decisiones de diseño o implementa código ante una descripción vaga, sin esperar las decisiones necesarias del estudiante. |

## Selección de mensajes destacados con íconos

Usá `turn.observables` para destacar mensajes del estudiante que aporten evidencia relevante para los objetivos del experimento, en particular para la **comprensión observable durante la resolución** descrita en [objetivos-del-experimento.md](./objetivos-del-experimento.md). Evaluá el contenido del mensaje y las decisiones que expresa, no si el agente produjo código ni si la solución final quedó correcta.

La evidencia puede aparecer cuando el estudiante propone una decisión pertinente, corrige o rechaza una propuesta, detecta un problema, o guía una modificación de acuerdo con el comportamiento esperado. Que el agente sugiera o implemente una solución, o que el estudiante simplemente la acepte, no demuestra por sí solo comprensión: no agregues un ícono por esos motivos. Si el turno no contiene evidencia clara de una categoría, dejá `observables` como lista vacía. No hace falta etiquetar todos los turnos ni destacar cada decisión.

Usá las categorías e íconos de la leyenda del chat (como en `estudiante-2/chat.json`):

| Ícono | Categoría | Cuándo aplicarlo |
| --- | --- | --- |
| 📦 | Modelado del estado y alcance de variables | El estudiante decide o corrige qué información conserva un objeto, cuál se pasa como parámetro o cuál es temporal; también al detectar estado innecesario, duplicado o compartido incorrectamente. |
| 🔄 | Polimorfismo y contratos | El estudiante orienta el uso de objetos intercambiables mediante mensajes compatibles, considera parámetros, retornos o compromisos de comportamiento, o detecta y corrige una incompatibilidad del contrato. |
| 🧬 | Herencia y redefinición | El estudiante decide o corrige qué comportamiento es común y cuál varía en una jerarquía, guía un algoritmo con pasos redefinibles, o distingue entre redefinir y extender con `super`. |

Un mismo mensaje puede evidenciar más de una categoría; en ese caso, incluí un objeto por cada ícono aplicable. El `label` debe coincidir con la categoría de la leyenda y el `icon` con su símbolo. No infieras una categoría solo porque el turno mencione una clase, variable, subclase o método: el mensaje debe mostrar una decisión, evaluación o corrección del estudiante relacionada con ella. Los íconos no reemplazan `student.decisions`; destacan evidencia y no son una medida automática del nivel de comprensión.

## Ejemplo

```json
{
  "student": "Estudiante 2",
  "notice": "La hora corresponde al turno registrado.",
  "legend": ["📦 Modelado del estado"],
  "links": [
    { "label": "Enunciado", "href": "visor.html?archivo=enunciado" },
    { "label": "Solución", "href": "visor.html?archivo=solucion" }
  ],
  "footer": "Experimento de Wollok IA con estudiantes reales.",
  "summary": {
    "observedDuration": "29 min 59 s",
    "completedRequirements": 0,
    "totalRequirements": 3
  },
  "turns": [
    {
      "number": "001",
      "date": "2026-11-19",
      "time": "16:52",
      "observables": [
        { "label": "Modelado del estado", "icon": "📦" }
      ],
      "student": {
        "html": "<p>Mensaje del estudiante con <code>formato</code>.</p>",
        "decisions": ["Entidad <code>Pedido</code> confirmada."]
      },
      "agent": {
        "html": "<p>Respuesta del agente.</p>"
      },
      "code": "class Pedido {\\n}"
    }
  ]
}
```

`code` y `duplicate` son opcionales; los demás campos deben respetar los tipos indicados. Mantené los turnos en el orden deseado y guardá el archivo como UTF-8.
