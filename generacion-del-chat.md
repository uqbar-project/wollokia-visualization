# Estructura de los archivos JSON

El visor (`index.html`) separa la presentación de los datos de cada estudiante. El archivo predeterminado es `estudiante-1/chat.json`; para mostrar otro, guardá un JSON con la misma estructura dentro de la carpeta de ese estudiante y abrí `index.html?datos=estudiante-2/chat.json`.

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
| `turns` | lista de objetos | Turnos en el orden en que deben mostrarse. |

Cada turno contiene:

| Campo | Tipo | Descripción |
| --- | --- | --- |
| `number` | texto | Número del turno; se usa texto para conservar ceros iniciales (por ejemplo, `"001"`). |
| `date` | texto | Fecha ISO `AAAA-MM-DD`; se muestra un separador cuando cambia la fecha. |
| `time` | texto | Hora asociada al turno, normalmente `HH:mm`. |
| `duplicate` | texto (opcional) | Etiqueta para registros duplicados, por ejemplo `"registro 1"`. |
| `observables` | lista de objetos | Indicadores del turno. Cada objeto tiene `label` (descripción accesible) e `icon` (emoji o símbolo). Puede ser una lista vacía. |
| `student` | objeto | Mensaje del estudiante: `html` y lista `decisions`. |
| `agent` | objeto | Respuesta del agente: `html`. |
| `code` | texto (opcional) | Código escrito en ese turno; se omite si no hay bloque de código. |

Los campos `student.html`, `agent.html` y cada elemento de `student.decisions` admiten fragmentos HTML para conservar párrafos, saltos de línea y formato en línea (por ejemplo, `<p>`, `<br>` y `<code>`). Usá solo HTML confiable: el visor inserta estos campos como HTML. El resto de los textos se presenta como texto plano.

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
