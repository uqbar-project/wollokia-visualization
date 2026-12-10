# Registro de interacciones con IA

- **Proyecto:** prueba-ia-pdep
- **Estudiante:** _(completar)_
- **Objetivo del experimento:** analizar cómo se usa la asistencia de IA en el aprendizaje de diseño de software.
- **Formato:** un turno por entrada, en orden cronológico.

---

<!-- student-interaction:turno-001-manual manual -->
## Turno 001 — 2026-11-19T16:59:54-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md, solucion.wlk

**Mensaje del estudiante:**

> Crea una clase abstracta Material y otra abstracta que sea Herramienta, ambas tienen la propiedad "stock" que es un numero, un metodo que es un booleano y devuelve si puede ser entregado (las herramientas pueden ser entregadas si tienen suficiente stock, ej. si los martillos en stock son 5 no puedo entregar 7 martillos, y ademas las herramientas solo se pueden entregar si la distancia del pedido es de hasta 50 km, y materiales tiene la condicion adicional que solo se puede entregar si la cantidad es de 2 o mas), los pedidos tienen una lista de items que son las cantidades de los productos que se quieren, como por ej. [new Arena(), new Arena(), new Martillo(), new Martillo(), new Martillo(), new Soldadora()], entiende un mensaje de si puede ser entregado que consulta el stock de los productos y si pueden entregarse, si se cumple se puede registrar la entrega que lo deja en una lista de pedidos entregados ademas de restar el stock de los productos usados, y se puede saber el precio de un pedido

**Respuesta del agente:**

> Creé las clases vacías `Material` y `Herramienta` en `solucion.wlk`, como pediste.
>
> (En Wollok no existe una palabra clave `abstract`; por eso quedaron definidas como clases comunes por ahora.)
>
> **Quedó pendiente (no lo definiste todavía):**
> - Cómo declarar `stock` en `Material` y `Herramienta` (si es una referencia que puede cambiar o no, y cómo se inicializa).
> - El nombre y los parámetros del método booleano que indica si puede ser entregado, y cómo recibe la cantidad y la distancia según corresponda.
> - Cómo querés modelar los pedidos y los ítems (cantidades de productos), incluyendo sus nombres y estructura.
> - Dónde guardar la lista de pedidos entregados y con qué nombre/mensajes.
> - Los nombres de los mensajes para consultar si se puede entregar, registrar la entrega y calcular el precio (en pedidos, ítems y/o productos, según lo definas).
>
> Para poder agregar `stock` en el próximo incremento: **¿cómo querés declarar `stock` en `Material` y `Herramienta` (si puede cambiar y cuál es su valor inicial o forma de inicialización)?**

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: clase `Material`.
- Entidad: clase `Herramienta`.
- Dato mencionado: ambas deben tener `stock` (declaración pendiente).

**Código escrito:** sí

```wollok
class Material {
}

class Herramienta {
}
```

**Verificación:** no aplica

---

<!-- student-interaction:turno-002-manual manual -->
## Turno 002 — 2026-11-19T17:03:55-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md, solucion.wlk

**Mensaje del estudiante:**

> stock es un numero, como es una clase abstracta puede ser un var property sin valor y que solo se de valor en sus subclases, por ejemplo que Martillo tenga un stock de 5

**Respuesta del agente:**

> Agregué `stock` como `var property stock` (sin valor inicial) en `Material` y `Herramienta`, para que se defina al crear instancias de sus subclases (como el ejemplo que mencionaste: un martillo con stock 5).
>
> **Quedó pendiente (no lo definiste todavía):**
> - El nombre y los parámetros del método booleano que indica si puede ser entregado, y cómo usa el stock, la cantidad y la distancia según corresponda a `Material` o `Herramienta`.
> - Cómo modelar los pedidos y los ítems (nombres y estructura), incluyendo el ejemplo que mencionaste con productos como `Arena`, `Martillo` y `Soldadora`.
> - Dónde guardar la lista de pedidos entregados y con qué nombre/mensajes.
> - Los mensajes para consultar si un pedido puede entregarse, registrar la entrega (restando stock) y calcular el precio.
>
> Para el próximo incremento: **¿cómo querés que se llame el método booleano que indica si puede ser entregado, y qué parámetros necesita?**

**Decisiones de diseño tomadas por el estudiante:**

- Dato: `stock` es un número.
- Dato: `stock` se declara como `var property` sin valor inicial en `Material` y `Herramienta`, para que se le dé valor en sus subclases/instancias (ejemplo mencionado: `Martillo` con stock 5).

**Código escrito:** sí

```wollok
class Material {
  var property stock
}

class Herramienta {
  var property stock
}
```

**Verificación:** no aplica

---

<!-- student-interaction:turno-003-manual manual -->
## Turno 003 — 2026-11-19T17:14:43-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md, solucion.wlk

**Mensaje del estudiante:**

> Enfoquemonos primero en crear la clase Pedido, que entiende un mensaje puedeEntregarse() que consulta el stock de la lista de productos

**Respuesta del agente:**

> Agregué la clase `Pedido` con el mensaje `puedeEntregarse()` en `solucion.wlk`.
>
> **Quedó pendiente (no lo definiste todavía):**
> - Cómo representar y nombrar la lista de productos/ítems del pedido (por ejemplo, si es un atributo y cómo se inicializa).
> - Cómo debe `puedeEntregarse()` consultar el stock de esa lista y qué resultado booleano devolver.
> - Cómo se modelan los ítems (cantidades de productos) y cómo se relacionan con los productos para consultar el stock.
>
> Para poder escribir la consulta en el próximo incremento: **¿cómo querés representar en `Pedido` la lista que debe consultar `puedeEntregarse()` (cómo se llama y qué contiene cada elemento)?**

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: clase `Pedido`.
- Mensaje: `puedeEntregarse()` en `Pedido` (sin parámetros indicados).
- Responsabilidad indicada: `puedeEntregarse()` consulta el stock de la lista de productos (implementación pendiente).

**Código escrito:** sí

```wollok
class Pedido {
  method puedeEntregarse() {
  }
}
```

**Verificación:** no aplica

---

<!-- student-interaction:turno-004-manual manual -->
## Turno 004 — 2026-11-19T17:23:34-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md, solucion.wlk

**Mensaje del estudiante:**

> Es un atributo que se inicializa como una lista vacia, hace un recorrido para verificar si por cada producto cumple su stock y puede entregarse ese producto, y los items indican la cantidadSolicitida, por ej. [new Arena(cantidad = 2), new Martillo(cantidad = 3), new Soldadora(cantidad = 1)]

**Respuesta del agente:**

> Tomé estas definiciones para `Pedido`:
> - Tiene un atributo que se inicializa como una lista vacía (nombre todavía no definido).
> - `puedeEntregarse()` debe recorrer esa lista para verificar que cada elemento cumpla su stock y pueda entregarse.
> - Los ítems indican la cantidad solicitada (en tu ejemplo aparece `cantidad = ...` al crear `Arena`, `Martillo` y `Soldadora`).
>
> No modifiqué `solucion.wlk` en este turno porque todavía faltan datos indispensables para escribir ese incremento sin inventar nombres ni comportamiento.
>
> **Quedó pendiente:**
> - El nombre del atributo/lista en `Pedido`.
> - Cómo debe devolver `puedeEntregarse()` el resultado del recorrido (booleano).
> - Qué mensaje debe enviarse a cada elemento para saber si puede entregarse y qué parámetros necesita (por ejemplo, cómo intervienen stock, cantidad solicitada y distancia).
> - Cómo y dónde se define la cantidad solicitada en los ítems/productos, y qué clases/estructura representan `Arena`, `Martillo` y `Soldadora`.
>
> Para poder agregar el atributo en `Pedido`: **¿cómo querés que se llame la lista que se inicializa vacía?**

**Decisiones de diseño tomadas por el estudiante:**

- Dato/relación: `Pedido` tiene un atributo que se inicializa como una lista vacía (nombre pendiente).
- Responsabilidad: `puedeEntregarse()` recorre esa lista para verificar que cada elemento cumpla su stock y pueda entregarse (detalle pendiente).
- Dato: los ítems indican la cantidad solicitada (ejemplo mencionado: `new Arena(cantidad = 2), new Martillo(cantidad = 3), new Soldadora(cantidad = 1)`).

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:turno-005-manual manual -->
## Turno 005 — 2026-11-19T17:26:06-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md, solucion.wlk

**Mensaje del estudiante:**

> items

**Respuesta del agente:**

> Para agregar el atributo `items` inicializado como lista vacía en `Pedido`, necesito una decisión indispensable: **¿`items` puede cambiar después de inicializarse o no?**
>
> **Quedó pendiente:**
> - Declaración completa de `items` en `Pedido` (según si puede cambiar o no).
> - Cómo `puedeEntregarse()` recorre `items` y qué resultado booleano devuelve.
> - Qué mensaje debe entender cada elemento para saber si puede entregarse y con qué parámetros (stock, cantidad solicitada, distancia).
> - Cómo y dónde se define la cantidad solicitada y la estructura de los ítems/productos (`Arena`, `Martillo`, `Soldadora`, etc.).

**Decisiones de diseño tomadas por el estudiante:**

- Dato/relación: el atributo de `Pedido` se llama `items` y se inicializa como una lista vacía (mutabilidad/forma de declaración pendiente).

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:turno-006-manual manual -->
## Turno 006 — 2026-11-19T17:29:53-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md, solucion.wlk

**Mensaje del estudiante:**

> No deberia poder cambiar porque se deberia elegir una sola vez la lista de items para un pedido, seria raro que cambie un pedido sobre la marcha

**Respuesta del agente:**

> Agregué en `Pedido` el atributo `const items = []` (no cambia su referencia y se inicializa como lista vacía), según lo que definiste.
>
> **Quedó pendiente (no lo definiste todavía):**
> - Cómo debe `puedeEntregarse()` recorrer `items` y qué resultado booleano devolver.
> - Qué mensaje debe entender cada elemento de `items` para saber si puede entregarse, y con qué parámetros (stock, cantidad solicitada, distancia).
> - Cómo y dónde se define la cantidad solicitada y la estructura/clases de los ítems o productos (por ejemplo `Arena`, `Martillo`, `Soldadora`).
>
> Para poder implementar el recorrido en el próximo incremento: **qué mensaje querés que `puedeEntregarse()` le envíe a cada elemento de `items`, y con qué parámetros?**

**Decisiones de diseño tomadas por el estudiante:**

- Dato/relación: `items` en `Pedido` no puede cambiar (se elige una sola vez) y se inicializa como una lista vacía (`const items = []`).

**Código escrito:** sí

```wollok
class Pedido {
  const items = []

  method puedeEntregarse() {
  }
}
```

**Verificación:** no aplica

---
