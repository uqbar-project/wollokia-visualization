# Guía del proyecto

Este proyecto sirve para visualizar y analizar los datos de un experimento con estudiantes sobre el uso de IA para generar programas en Wollok, mientras los estudiantes toman decisiones sobre el diseño del software. El foco es presentar y facilitar el análisis del proceso y sus datos, no evaluar a los estudiantes.

Todos los datos publicados deben ser anónimos. No incluyas nombres, datos de contacto ni otros detalles que permitan identificar a los participantes; usá identificadores como «Estudiante 1».

`index.html` es la landing con el listado de estudiantes; `chat.html` es el visor genérico. Los datos de cada estudiante están en su carpeta, por ejemplo `estudiante-1/chat.json`.

Para entender o agregar un caso:

- Consultá [generacion-del-chat.md](generacion-del-chat.md) para el esquema JSON y las instrucciones para generar otros chats.
- Usá `interacciones-ia.md` como registro fuente de la conversación.
- El enunciado y los archivos Wollok asociados están en la carpeta de cada estudiante.
- Generá o actualizá `chat.json` siguiendo [generacion-del-chat.md](generacion-del-chat.md). Mantené el JSON legible por personas (UTF-8, indentación consistente y turnos en orden) y fiel al registro fuente; no agregues datos ni interpretaciones que no estén respaldados por la conversación.
- Desde la landing, cada estudiante enlaza a `chat.html?datos=<carpeta>/chat.json`.
- El visor carga `estudiante-1/chat.json` por defecto. Para otro archivo, usá `chat.html?datos=estudiante-2/chat.json`.

Serví el proyecto por HTTP al probar el visor; la carga del JSON puede fallar si se abre `index.html` directamente como archivo local.
