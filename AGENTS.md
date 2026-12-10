# Guía del proyecto

Este proyecto muestra conversaciones entre estudiantes y un agente. `index.html` es el visor genérico; los datos de cada estudiante están en su carpeta, por ejemplo `estudiante-1/chat.json`.

Para entender o agregar un caso:

- Consultá [generacion-del-chat.md](generacion-del-chat.md) para el esquema JSON y las instrucciones para generar otros chats.
- Consultá `estudiante-1/interacciones-ia.md` como registro fuente de la conversación.
- El enunciado y los archivos Wollok asociados están en `estudiante-1/`.
- El visor carga `estudiante-1/chat.json` por defecto. Para otro archivo, usá `index.html?datos=estudiante-2/chat.json`.

Serví el proyecto por HTTP al probar el visor; la carga del JSON puede fallar si se abre `index.html` directamente como archivo local.
