# Registro de interacciones con IA

- **Proyecto:** prueba-ia-pdep
- **Estudiante:** _(completar)_
- **Objetivo del experimento:** analizar cómo se usa la asistencia de IA en el aprendizaje de diseño de software.
- **Formato:** un turno por entrada, en orden cronológico.

---

<!-- student-interaction:turno-20261124-pedido-clase-inicial manual -->
## Turno 001 — 2026-11-24T14:54:42-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, enunciado.md, interacciones-ia.md

**Mensaje del estudiante:**

> vamos con los requerimientos principales.
> Quiero una clase llamada "Pedido" que tenga un metodo por ahora vacio llamado " puedeEntregarPedido(pedido) " una lista " var pedidosEntregados = []" y nada más por ahora

**Respuesta del agente:**

> Listo: en `solucion.wlk` quedó la clase `Pedido` con el método vacío `puedeEntregarPedido(pedido)` y la lista `var pedidosEntregados = []`, sin agregar nada más.
>
> Queda pendiente definir el comportamiento del método y el resto de los requerimientos para cuando quieras seguir.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Pedido (clase).
- Métodos y parámetros: puedeEntregarPedido(pedido), con parámetro pedido y cuerpo vacío.
- Datos y relaciones: pedidosEntregados, lista inicializada con [], declarada con var.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido(pedido) {
    }

    var pedidosEntregados = []
}
```

**Verificación:** No se ejecutaron tests: el cambio es solo la estructura solicitada y todavía no hay comportamiento definido.

---

<!-- student-interaction:turno-20261124-stock-clase-inicial manual -->
## Turno 002 — 2026-11-24T14:59:15-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> bien, ahora una clase llamada "Stock" que tenga como atributo una lista "const productos = []"

**Respuesta del agente:**

> Listo: agregué la clase `Stock` en `solucion.wlk` con el atributo `const productos = []`, sin nada más.
>
> Queda pendiente definir sus mensajes y comportamiento.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Stock (clase).
- Datos y relaciones: productos, lista inicializada con [], declarada con const.

**Código escrito:** sí

```wollok
class Stock {
    const productos = []
}
```

**Verificación:** No se ejecutaron tests: el cambio es solo la estructura solicitada y todavía no hay comportamiento definido.

---

<!-- student-interaction:turno-20261124-ideas-items-rechazo manual -->
## Turno 003 — 2026-11-24T15:01:38-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** enunciado.md, interacciones-ia.md

**Mensaje del estudiante:**

> podes tirarme ideas de como modelarias el tema de los items?

**Respuesta del agente:**

> No puedo decidir eso por vos: proponer un modelo para los items sería diseñar en tu lugar. Lo que sí puedo hacer es ayudarte a pensar las decisiones.
>
> ¿Qué información creés que debe quedar registrada de cada item para que el sistema pueda responder las consultas del requerimiento?

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:turno-20261124-ajustes-pedido-y-objeto manual -->
## Turno 004 — 2026-11-24T15:07:42-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> sacale el parametro a puedeEntregarPedido, agregale a la clase Pedido el atributo "const km = 0 " y "const listaDeItems = []"
> Y crea el objeto ArmandoParedes y dentro de ese object move la var pedidosEntregados = [] de Pedido

**Respuesta del agente:**

> Listo: en `solucion.wlk` `puedeEntregarPedido()` ya no recibe parámetros, `Pedido` tiene `const km = 0` y `const listaDeItems = []`, y `var pedidosEntregados = []` quedó movida al objeto `ArmandoParedes`.

**Decisiones de diseño tomadas por el estudiante:**

- Métodos y parámetros: puedeEntregarPedido() sin parámetros (se quitó pedido).
- Datos y relaciones: Pedido incorpora const km = 0 y const listaDeItems = [].
- Entidad: ArmandoParedes (objeto).
- Datos y relaciones: var pedidosEntregados = [] se movió de Pedido a ArmandoParedes.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
    }

    const km = 0
    const listaDeItems = []
}

class Stock {
    const productos = []
}

object ArmandoParedes {
    var pedidosEntregados = []
}
```

**Verificación:** No se ejecutaron tests: los cambios son de estructura y todavía no hay comportamiento definido.

---

<!-- student-interaction:turno-20261124-entregar-pedido manual -->
## Turno 005 — 2026-11-24T15:09:16-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> ahora dentro de la clase ArmandoParedes un metodo que sea entregarPedido(pedido) que dentro haga self.pedidosEntregados.add(pedido)

**Respuesta del agente:**

> Al agregar `entregarPedido(pedido)` vi que `solucion.wlk` quedó con `object armandoParedes`, `const pedidosEntregados` y `pedidosEntregados.add(pedido)`, distinto de lo que pediste (`ArmandoParedes`, `var` y `self.pedidosEntregados.add(pedido)`). ¿Qué versión querés que quede?

**Decisiones de diseño tomadas por el estudiante:**

- Métodos y parámetros: entregarPedido(pedido) en ArmandoParedes, con parámetro pedido.
- Responsabilidades: el cuerpo agrega el pedido recibido a pedidosEntregados mediante self.pedidosEntregados.add(pedido).

**Código escrito:** sí

```wollok
object armandoParedes {

    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** Se escribió el método solicitado, pero al verificar el archivo aparecieron cambios no pedidos (nombre en minúscula, const en lugar de var y acceso directo en lugar de self.). Se consultó al estudiante antes de modificarlos. No se ejecutaron tests.

---

<!-- student-interaction:turno-20261124-restaurar-version manual -->
## Turno 006 — 2026-11-24T15:11:38-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> volve a la que habias dejado vos

**Respuesta del agente:**

> Listo: volví a `object ArmandoParedes` con `var pedidosEntregados = []` y `self.pedidosEntregados.add(pedido)` en `entregarPedido(pedido)`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: ArmandoParedes (objeto, con esa mayúscula).
- Datos y relaciones: pedidosEntregados declarado con var.
- Responsabilidades: entregarPedido(pedido) usa self.pedidosEntregados.add(pedido).

**Código escrito:** sí

```wollok
object ArmandoParedes {
    var pedidosEntregados = []

    method entregarPedido(pedido) {
        self.pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-nombre-const-sin-self manual -->
## Turno 007 — 2026-11-24T15:13:24-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> corregi el nombre de el object ArmandoParedes a armandoParedes, saca el self del metodo, y hace const la lista

**Respuesta del agente:**

> Listo: el objeto se llama ahora `armandoParedes`, `pedidosEntregados` es `const` y `entregarPedido(pedido)` usa `pedidosEntregados.add(pedido)` sin `self`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: armandoParedes (objeto, renombrado desde ArmandoParedes).
- Datos y relaciones: pedidosEntregados declarado con const.
- Responsabilidades: entregarPedido(pedido) usa pedidosEntregados.add(pedido), sin self.

**Código escrito:** sí

```wollok
object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-productos-y-hay-de manual -->
## Turno 008 — 2026-11-24T15:17:24-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> ahora modela estos objects "martillo" , "arena" , "soldadora" y en stock agrega un method que sea hayDe(cantidad) y dentro consulta si hay la cantidad en productos

**Respuesta del agente:**

> Listo: agregué los objetos `martillo`, `arena` y `soldadora` vacíos, y en `Stock` el método `hayDe(cantidad)` con el cuerpo todavía vacío. ¿Cómo se determina, a partir de `productos`, que hay la cantidad pedida?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: martillo, arena y soldadora (objetos, sin atributos ni métodos definidos).
- Métodos y parámetros: hayDe(cantidad) en Stock, con parámetro cantidad; cuerpo pendiente.
- Datos y relaciones: productos sigue siendo una lista declarada con const en Stock.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
    }

    const km = 0
    const listaDeItems = []
}

class Stock {
    const productos = []

    method hayDe(cantidad) {
    }
}

object martillo {
}

object arena {
}

object soldadora {
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: el cuerpo de hayDe(cantidad) quedó pendiente de definir.

---

<!-- student-interaction:turno-20261124-hay-de-item manual -->
## Turno 009 — 2026-11-24T15:21:07-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> Yo habia pensado con un " return ocurrencesOf(item) => cantidad " asi que falta agregar el parametro item al metodo

**Respuesta del agente:**

> Listo: `hayDe(cantidad, item)` ahora devuelve `productos.occurrencesOf(item) >= cantidad`. Escribí el mensaje con la sintaxis de Wollok (`occurrencesOf` y `>=`).

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Stock (método hayDe).
- Mensajes: occurrencesOf(item) enviado a productos.
- Métodos y parámetros: hayDe(cantidad, item) en Stock, con parámetros cantidad e item.
- Datos y relaciones: productos sigue siendo la lista declarada con const en Stock.
- Responsabilidades: ninguna nueva definida en este turno.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
    }

    const km = 0
    const listaDeItems = []
}

class Stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
}

object arena {
}

object soldadora {
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-item-puede-ser-entregado manual -->
## Turno 010 — 2026-11-24T15:38:52-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> ahora en los 3 items, un mensaje polimorfico, con el metodo itemPuedeSerEntregado(pedido)
>
> En martillo y soldadora como son herramientas lo que va dentro del metodo es lo siguiente:
> return pedido.km() =< 50
>
> y en materiales como arena
> return listaDeItems.ocurrencesOf(arena) => 2

**Respuesta del agente:**

> Listo: agregué `itemPuedeSerEntregado(pedido)` a `martillo`, `soldadora` y `arena`, con la misma firma. En las herramientas queda `return pedido.km() <= 50` y en `arena` `return pedido.listaDeItems().occurrencesOf(arena) >= 2`; adapté los operadores y `occurrencesOf` a la sintaxis de Wollok. Queda pendiente decidir si `km` y `listaDeItems` se exponen como `property` en `Pedido` para que esos mensajes estén disponibles.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: martillo, soldadora y arena (objetos; mismo mensaje polimórfico).
- Mensajes: itemPuedeSerEntregado(pedido) en los tres objetos; pedido.km(); pedido.listaDeItems().occurrencesOf(arena).
- Métodos y parámetros: itemPuedeSerEntregado(pedido) en cada objeto, con parámetro pedido.
- Datos y relaciones: no se agregaron datos; arena se refiere a sí mismo por su nombre y consulta la lista del pedido recibido.
- Responsabilidades: martillo y soldadora responden según km <= 50; arena según la cantidad de ocurrencias >= 2.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
    }

    const km = 0
    const listaDeItems = []
}

class Stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method itemPuedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(arena) >= 2
    }
}

object soldadora {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-getter-y-all manual -->
## Turno 011 — 2026-11-24T15:46:00-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> en arena pone self en vez de arena, en Pedido km deberia tener su getter, el metodo puedeEntregarPedido() creo que deberia ser return listaDeItems.all(itemPuedeSerEntregado)

**Respuesta del agente:**

> Listo: en `arena` el mensaje usa `self`; `km` quedó como `const property km = 0` (getter `km()`), y `puedeEntregarPedido()` ahora devuelve `listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })`. Escribí `all` con bloque y pasé `self` porque el mensaje recibe un parámetro. Sigue pendiente decidir si `listaDeItems` también se expone como `property` para `pedido.listaDeItems()`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Pedido (método puedeEntregarPedido, atributo km) y arena (método itemPuedeSerEntregado).
- Mensajes: occurrencesOf(self) en arena; km() como getter de Pedido; listaDeItems.all({ item => item.itemPuedeSerEntregado(self) }); itemPuedeSerEntregado(self).
- Métodos y parámetros: puedeEntregarPedido() sin parámetros; itemPuedeSerEntregado(pedido) en arena con self como argumento interno.
- Datos y relaciones: km declarado const property; listaDeItems sigue declarada con const, sin property.
- Responsabilidades: Pedido consulta que todos sus items puedan ser entregados; arena se cuenta a sí mismo en la lista del pedido recibido.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })
    }

    const property km = 0
    const listaDeItems = []
}

class Stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method itemPuedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(self) >= 2
    }
}

object soldadora {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-lista-de-items-property manual -->
## Turno 012 — 2026-11-24T15:47:52-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> si hacelo property tambien

**Respuesta del agente:**

> Listo: `listaDeItems` quedó como `const property listaDeItems = []`, así que `pedido.listaDeItems()` tiene getter disponible.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Pedido (atributo listaDeItems).
- Mensajes: se habilita el getter listaDeItems() en Pedido.
- Métodos y parámetros: ningún cambio en los métodos de este turno.
- Datos y relaciones: listaDeItems pasa a estar declarada con const property.
- Responsabilidades: ninguna nueva definida en este turno.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method itemPuedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(self) >= 2
    }
}

object soldadora {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-clase-item manual -->
## Turno 013 — 2026-11-24T15:50:44-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> modela una clase Item que tenga como atributo const property producto y const property cantidad y un metodo itemPuedeSerEntregado (pedido)
> return producto.itemPuedeSerEntregado(pedido) and stock.hayDe(self.cantidad, self.producto)

**Respuesta del agente:**

> Listo: agregué la clase `Item` con `const property producto`, `const property cantidad` y `itemPuedeSerEntregado(pedido)` con la expresión que indicaste. Queda pendiente definir el objeto `stock` que recibe `hayDe`; por ahora solo existe la clase `Stock`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Item (clase).
- Mensajes: producto.itemPuedeSerEntregado(pedido); stock.hayDe(self.cantidad, self.producto); getters producto() y cantidad() por property.
- Métodos y parámetros: itemPuedeSerEntregado(pedido) en Item, con parámetro pedido.
- Datos y relaciones: producto y cantidad declarados como const property; referencia a stock pendiente de definición.
- Responsabilidades: Item delega la condición al producto y consulta el stock por cantidad y producto.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido) {
        return producto.itemPuedeSerEntregado(pedido) and stock.hayDe(self.cantidad, self.producto)
    }
}

class Stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method itemPuedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(self) >= 2
    }
}

object soldadora {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-stock-object manual -->
## Turno 014 — 2026-11-24T15:52:10-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> stock ahora es un object

**Respuesta del agente:**

> Listo: `Stock` pasó a ser el objeto `stock`, conservando `productos` y `hayDe(cantidad, item)`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: stock (objeto, antes clase Stock).
- Mensajes: hayDe(cantidad, item) sigue disponible en stock.
- Métodos y parámetros: sin cambios en la firma de hayDe(cantidad, item).
- Datos y relaciones: productos sigue siendo una lista declarada con const dentro de stock.
- Responsabilidades: sin cambios en este turno.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido) {
        return producto.itemPuedeSerEntregado(pedido) and stock.hayDe(self.cantidad, self.producto)
    }
}

object stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method itemPuedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(self) >= 2
    }
}

object soldadora {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-item-sin-self manual -->
## Turno 015 — 2026-11-24T15:54:39-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> saca los self de el return de la clase item

**Respuesta del agente:**

> Listo: en `Item` el return quedó `return producto.itemPuedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Item (método itemPuedeSerEntregado).
- Mensajes: producto.itemPuedeSerEntregado(pedido); stock.hayDe(cantidad, producto), sin self.
- Métodos y parámetros: sin cambios en la firma.
- Datos y relaciones: se accede a cantidad y producto directamente dentro de Item.
- Responsabilidades: sin cambios en este turno.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido) {
        return producto.itemPuedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)
    }
}

object stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method itemPuedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(self) >= 2
    }
}

object soldadora {
    method itemPuedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-renombrar-puede-ser-entregado manual -->
## Turno 016 — 2026-11-24T15:56:00-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> en los objetos martillo arena y soldadora cambia el nombre del metodo a puedeSerEntregado(pedido) y en la clase item corregi el nombre dentro del return para que no haya errores

**Respuesta del agente:**

> Listo: los objetos `martillo`, `arena` y `soldadora` ahora responden `puedeSerEntregado(pedido)`, y el return de `Item` llama a `producto.puedeSerEntregado(pedido)`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: martillo, arena y soldadora (objetos) e Item (clase).
- Mensajes: puedeSerEntregado(pedido) en los tres objetos; producto.puedeSerEntregado(pedido) en Item; stock.hayDe(cantidad, producto) sin cambios.
- Métodos y parámetros: se renombra el método en los tres objetos; Item conserva itemPuedeSerEntregado(pedido).
- Datos y relaciones: sin cambios en este turno.
- Responsabilidades: sin cambios en este turno.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido) {
        return producto.puedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)
    }
}

object stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method puedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(self) >= 2
    }
}

object soldadora {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-consulta-tests manual -->
## Turno 017 — 2026-11-24T15:56:54-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> que decis funciona esto? vamos con los tests?

**Respuesta del agente:**

> Por los nombres, encaja: `Pedido` llama `itemPuedeSerEntregado(self)` a cada `Item`, `Item` llama `puedeSerEntregado(pedido)` al producto y `stock.hayDe(cantidad, producto)`; `km()` y `listaDeItems()` ya tienen getter. No lo validé con el intérprete. Para escribir tests todavía falta decidir cómo se cargan los productos del stock y los items del pedido, y qué `km` querés usar (hoy es 0 fijo). ¿Qué escenario concreto querés probar: productos en stock, items del pedido, km y resultado esperado?

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna en este turno: se pidió una opinión sobre el código y se propuso avanzar con tests.

**Código escrito:** no

**Verificación:** No se ejecutaron tests: `testSolucion.wtest` está vacío y no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-escenario-tests manual -->
## Turno 018 — 2026-11-24T15:58:22-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> Entregar a 35 km:
>     - 2 metros cúbicos de arena
>     - 3 martillos
>     - 1 soldadora testea esos casos

**Respuesta del agente:**

> Antes de escribir los tests necesito un dato: `stock` es un objeto con `productos` privado y hoy no hay ningún mensaje para cargarlo. ¿Qué productos debe tener `stock` en este escenario y qué mensaje querés usar para cargarlos? Tomo `km = 35`, los ítems indicados y resultado esperado `true`. Aviso también que `arena` cuenta `self` dentro de `pedido.listaDeItems()`, que contiene `Item`, no `arena`; eso probablemente haga que el test de arena falle.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Pedido con km 35 e Items de arena, martillo y soldadora.
- Datos y relaciones: 2 metros cúbicos de arena, 3 martillos y 1 soldadora; resultado esperado implícito: entregable.
- Mensajes y carga de stock: pendiente de definir.

**Código escrito:** no

**Verificación:** No se ejecutaron tests: falta definir cómo cargar `stock.productos`; no se modificó `testSolucion.wtest`.

---

<!-- student-interaction:turno-20261124-eleccion-stock manual -->
## Turno 019 — 2026-11-24T16:02:47-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> agregale un property a la lista producto en stock o hacela clase, como creas que sea mas elegante, los productos que debe haber tienen que ser los necesarios para que devuelva true el test, y arregla el objeto arena

**Respuesta del agente:**

> No puedo elegir eso por vos: eso sería diseñar por mi cuenta. ¿Querés que `productos` sea `const property` dentro del objeto `stock` o que `stock` vuelva a ser una clase? Con esa definición avanzo; después vemos el arreglo de `arena`, que también necesita tu decisión.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna en este turno: se delegó en el agente la elección de representación de stock y la corrección de arena, lo cual no está permitido.
- Quedó definido que los productos del escenario son los necesarios para que el test devuelva true.

**Código escrito:** no

**Verificación:** No se ejecutaron tests: no se modificó ningún archivo de código.

---

<!-- student-interaction:turno-20261124-stock-clase-y-arena manual -->
## Turno 020 — 2026-11-24T16:04:38-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> ok, que vuelva a ser una clase, sigamos con el arreglo de arena

**Respuesta del agente:**

> Listo: `stock` volvió a ser la clase `Stock`, conservando `productos` y `hayDe(cantidad, item)`. Queda pendiente definir cómo `Item` accede a una instancia de `Stock`, porque hoy llama a `stock.hayDe(...)`. Para el arreglo de `arena`: hoy `occurrencesOf(self)` compara `arena` contra `Item`, no contra productos. ¿Cómo querés que cuente sus 2 metros cúbicos en el pedido?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Stock (clase, antes objeto stock).
- Mensajes: hayDe(cantidad, item) sigue disponible en Stock.
- Métodos y parámetros: sin cambios en la firma.
- Datos y relaciones: productos sigue siendo una lista declarada con const.
- Responsabilidades: sin cambios; queda pendiente el acceso desde Item y la corrección de arena.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido) {
        return producto.puedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)
    }
}

class Stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method puedeSerEntregado(pedido) {
        return pedido.listaDeItems().occurrencesOf(self) >= 2
    }
}

object soldadora {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete; sigue pendiente la corrección de arena.

---

<!-- student-interaction:turno-20261124-arena-y-stock-parametro manual -->
## Turno 021 — 2026-11-24T16:10:53-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> agrega esto en el metodo de arena
> const itemsDeArena = pedido.listaDeItems().filter({item => item.producto() == self})
> const metrosCubicos = itemsDeArena.sum({ item => item.cantidad() })
> return metrosCubicos >= 2
>
> y el como item accede agrega como parametro en su metodo el stock, y en la clase pedido cambia el return a esto listaDeItems.all({ item => item.itemPuedeSerEntregado(self, stock) })

**Respuesta del agente:**

> Listo: `arena` filtra los ítems de arena y suma sus cantidades; `Item.itemPuedeSerEntregado(pedido, stock)` recibe el stock y `Pedido` le pasa `self, stock`. Queda pendiente definir el `stock` al que apunta `Pedido`, porque hoy solo existe la clase `Stock`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: arena (objeto), Item (clase) y Pedido (clase).
- Mensajes: filter, sum, item.producto() e item.cantidad() en arena; itemPuedeSerEntregado(self, stock) desde Pedido; stock.hayDe(cantidad, producto) desde Item.
- Métodos y parámetros: itemPuedeSerEntregado(pedido, stock) en Item; puedeEntregarPedido() sin cambios en su firma; puedeSerEntregado(pedido) en arena sin cambios.
- Datos y relaciones: itemsDeArena y metrosCubicos como constantes locales en arena; stock pasado por parámetro desde Pedido hacia Item.
- Responsabilidades: arena valida el total de metros cúbicos; Pedido entrega el stock a cada Item.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self, stock) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido, stock) {
        return producto.puedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)
    }
}

class Stock {
    const productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method puedeSerEntregado(pedido) {
        const itemsDeArena = pedido.listaDeItems().filter({ item => item.producto() == self })
        const metrosCubicos = itemsDeArena.sum({ item => item.cantidad() })
        return metrosCubicos >= 2
    }
}

object soldadora {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete; queda pendiente el `stock` referenciado desde Pedido.

---

<!-- student-interaction:turno-20261124-stock-object-property manual -->
## Turno 022 — 2026-11-24T16:13:08-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> volve stock a un object y ponele property a su lista de productos

**Respuesta del agente:**

> Listo: `Stock` volvió a ser el objeto `stock` y `productos` es `const property productos = []` (getter `productos()`), así que `Pedido` ya puede pasar `stock` y desde los tests se puede cargar la lista con `stock.productos().add(...)`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: stock (objeto) con el atributo productos.
- Mensajes: productos() como getter; hayDe(cantidad, item) sigue disponible en stock.
- Métodos y parámetros: sin cambios en las firmas.
- Datos y relaciones: productos declarado con const property.
- Responsabilidades: stock vuelve a ser el receptor de hayDe desde Item, pasado por Pedido.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self, stock) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido, stock) {
        return producto.puedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)
    }
}

object stock {
    const property productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method puedeSerEntregado(pedido) {
        const itemsDeArena = pedido.listaDeItems().filter({ item => item.producto() == self })
        const metrosCubicos = itemsDeArena.sum({ item => item.cantidad() })
        return metrosCubicos >= 2
    }
}

object soldadora {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        pedidosEntregados.add(pedido)
    }
}
```

**Verificación:** No se ejecutaron tests: no se validó el código con el intérprete.

---

<!-- student-interaction:turno-20261124-test-entregar-35km manual -->
## Turno 023 — 2026-11-24T16:25:12-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> perfecto, arma el test con el caso que te pase, instancia y arma todo respectivamente

**Respuesta del agente:**

> Listo: armé el test `Entregar a 35 km`, cargué el stock con 2 arena, 3 martillos y 1 soldadora, y construí el pedido con esos ítems y `km = 35`. `wollok test` pasó: 1 test, 1 aprobado.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: Pedido e Item instanciados; stock cargado con los productos del escenario.
- Mensajes: stock.productos().add(...); new Pedido(...); new Item(...); pedido.puedeEntregarPedido().
- Métodos y parámetros: sin cambios en solucion.wlk; el test no recibe parámetros.
- Datos y relaciones: km 35; 2 metros cúbicos de arena, 3 martillos y 1 soldadora; resultado esperado true.
- Responsabilidades: ninguna nueva en solucion.wlk.

**Código escrito:** sí

```wollok
import solucion.*

test "Entregar a 35 km" {
    stock.productos().add(arena)
    stock.productos().add(arena)
    stock.productos().add(martillo)
    stock.productos().add(martillo)
    stock.productos().add(martillo)
    stock.productos().add(soldadora)

    const pedido = new Pedido(
        km = 35,
        listaDeItems = [
            new Item(producto = arena, cantidad = 2),
            new Item(producto = martillo, cantidad = 3),
            new Item(producto = soldadora, cantidad = 1)
        ]
    )

    assert.that(pedido.puedeEntregarPedido())
}
```

**Verificación:** `wollok test`: ✓ 1 passed ("Entregar a 35 km"); no errors ni warnings al construir el entorno.

---

<!-- student-interaction:turno-20261124-entregarPedido-if manual -->
## Turno 024 — 2026-11-24T16:29:21-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> bien ahora arma un test igual pero en el que por ejemplo no haya 3 de martillo si no 2, esto deberia devolver error o exception al ejecutar armandoParedes.entregarPedido , agrega en el object de armandoParedes en el metodo entregarPedido, un if(pedido.puedeEntregarPedido){ pedidosEntregaod.add(pedido)}

**Respuesta del agente:**

> Listo: `armandoParedes.entregarPedido(pedido)` ahora hace `if (pedido.puedeEntregarPedido()) { pedidosEntregados.add(pedido) }`; corregí el `()` del mensaje y el nombre `pedidosEntregados`. `wollok test` sigue pasando (1 aprobado). Para el test con 2 martillos: con este `if`, `entregarPedido` no lanza excepción cuando no se puede entregar, solo no agrega el pedido. ¿Querés que el test espere una excepción o que verifique que no se agregue?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: armandoParedes con la lista pedidosEntregados.
- Mensajes: entregarPedido(pedido) con guarda `if`.
- Métodos y parámetros: `if (pedido.puedeEntregarPedido())` y `pedidosEntregados.add(pedido)`.
- Datos y relaciones: sin nuevos datos; se mantiene pedidosEntregados.
- Responsabilidades: armandoParedes solo agrega el pedido si `puedeEntregarPedido()` es verdadero.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self, stock) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido, stock) {
        return producto.puedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)
    }
}

object stock {
    const property productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method puedeSerEntregado(pedido) {
        const itemsDeArena = pedido.listaDeItems().filter({ item => item.producto() == self })
        const metrosCubicos = itemsDeArena.sum({ item => item.cantidad() })
        return metrosCubicos >= 2
    }
}

object soldadora {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const pedidosEntregados = []

    method entregarPedido(pedido) {
        if (pedido.puedeEntregarPedido()) {
            pedidosEntregados.add(pedido)
        }
    }
}
```

**Verificación:** `wollok test`: ✓ 1 passed ("Entregar a 35 km"); no errors ni warnings al construir el entorno.

---

<!-- student-interaction:turno-20261124-test-pedidos-entregados manual -->
## Turno 025 — 2026-11-24T16:30:02-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> y tambien un test de que cuando sea exitoso el envio del pedido la lista de pedidosEntregados, se agregue el pedido

**Respuesta del agente:**

> Para el test positivo necesito poder observar la lista: hoy `pedidosEntregados` es privado y no tiene getter. ¿Querés que lo declare como `const property pedidosEntregados = []` para poder hacer `assert.that(armandoParedes.pedidosEntregados().includes(pedido))`?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: armandoParedes y su lista pedidosEntregados.
- Mensajes: se necesita un getter para observar pedidosEntregados desde el test.
- Métodos y parámetros: sin cambios en este turno.
- Datos y relaciones: pendiente de definir si pedidosEntregados se expone como property.
- Responsabilidades: sin cambios en este turno.

**Código escrito:** no

**Verificación:** No se ejecutaron tests: no se modificó código en este turno; queda pendiente la definición del estudiante.

---

<!-- student-interaction:turno-20261124-tests-entregarPedido manual -->
## Turno 026 — 2026-11-24T16:33:22-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> si me parecebien hace eso

**Respuesta del agente:**

> Listo: `pedidosEntregados` ahora es `const property`, agregué el test con 2 martillos (verifica `not puedeEntregarPedido()` y que no se agrega) y el test de envío exitoso (verifica que se agrega). `wollok test` pasó: 3 tests, 3 aprobados.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: armandoParedes con pedidosEntregados observable.
- Mensajes: pedidosEntregados() como getter; entregarPedido(pedido); puedeEntregarPedido(); occurrencesOf(pedido).
- Métodos y parámetros: sin cambios en las firmas; `if (pedido.puedeEntregarPedido())` se mantiene.
- Datos y relaciones: km 35; caso negativo con 2 martillos; caso positivo con 3 martillos; resultado esperado false/no agregado y true/agregado.
- Responsabilidades: armandoParedes agrega solo pedidos entregables; los tests verifican ambos caminos.

**Código escrito:** sí

```wollok
class Pedido {
    method puedeEntregarPedido() {
        return listaDeItems.all({ item => item.itemPuedeSerEntregado(self, stock) })
    }

    const property km = 0
    const property listaDeItems = []
}

class Item {
    const property producto
    const property cantidad

    method itemPuedeSerEntregado(pedido, stock) {
        return producto.puedeSerEntregado(pedido) and stock.hayDe(cantidad, producto)
    }
}

object stock {
    const property productos = []

    method hayDe(cantidad, item) {
        return productos.occurrencesOf(item) >= cantidad
    }
}

object martillo {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object arena {
    method puedeSerEntregado(pedido) {
        const itemsDeArena = pedido.listaDeItems().filter({ item => item.producto() == self })
        const metrosCubicos = itemsDeArena.sum({ item => item.cantidad() })
        return metrosCubicos >= 2
    }
}

object soldadora {
    method puedeSerEntregado(pedido) {
        return pedido.km() <= 50
    }
}

object armandoParedes {
    const property pedidosEntregados = []

    method entregarPedido(pedido) {
        if (pedido.puedeEntregarPedido()) {
            pedidosEntregados.add(pedido)
        }
    }
}
```

```wollok
import solucion.*

test "Entregar a 35 km" {
    stock.productos().add(arena)
    stock.productos().add(arena)
    stock.productos().add(martillo)
    stock.productos().add(martillo)
    stock.productos().add(martillo)
    stock.productos().add(soldadora)

    const pedido = new Pedido(
        km = 35,
        listaDeItems = [
            new Item(producto = arena, cantidad = 2),
            new Item(producto = martillo, cantidad = 3),
            new Item(producto = soldadora, cantidad = 1)
        ]
    )

    assert.that(pedido.puedeEntregarPedido())
}

test "No entregar a 35 km con 2 martillos" {
    stock.productos().clear()
    stock.productos().add(arena)
    stock.productos().add(arena)
    stock.productos().add(martillo)
    stock.productos().add(martillo)
    stock.productos().add(soldadora)

    const pedido = new Pedido(
        km = 35,
        listaDeItems = [
            new Item(producto = arena, cantidad = 2),
            new Item(producto = martillo, cantidad = 3),
            new Item(producto = soldadora, cantidad = 1)
        ]
    )

    assert.notThat(pedido.puedeEntregarPedido())

    armandoParedes.entregarPedido(pedido)

    assert.that(armandoParedes.pedidosEntregados().occurrencesOf(pedido) == 0)
}

test "Envio exitoso agrega el pedido a pedidosEntregados" {
    stock.productos().clear()
    stock.productos().add(arena)
    stock.productos().add(arena)
    stock.productos().add(martillo)
    stock.productos().add(martillo)
    stock.productos().add(martillo)
    stock.productos().add(soldadora)

    const pedido = new Pedido(
        km = 35,
        listaDeItems = [
            new Item(producto = arena, cantidad = 2),
            new Item(producto = martillo, cantidad = 3),
            new Item(producto = soldadora, cantidad = 1)
        ]
    )

    armandoParedes.entregarPedido(pedido)

    assert.that(armandoParedes.pedidosEntregados().occurrencesOf(pedido) >= 1)
}
```

**Verificación:** `wollok test`: ✓ 3 passed ("Entregar a 35 km", "No entregar a 35 km con 2 martillos", "Envio exitoso agrega el pedido a pedidosEntregados"); no errors ni warnings al construir el entorno.

---
