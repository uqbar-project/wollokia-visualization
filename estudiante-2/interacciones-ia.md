# Registro de interacciones con IA

- **Proyecto:** prueba-ia-pdep
- **Estudiante:** _(completar)_
- **Objetivo del experimento:** analizar cómo se usa la asistencia de IA en el aprendizaje de diseño de software.
- **Formato:** un turno por entrada, en orden cronológico.

---

<!-- student-interaction:sesion-2026-11-19-turno-001 manual -->
## Turno 001 — 2026-11-19T16:52:15-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** enunciado.md, solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> Dame un objeto que maneja productod de contruccion los cuales nos interesara poder relizar entregas a domicilio, 1.saber si un pedido se puede entregar(consultando el stock),2- registrar la entrega del pedido(descontar del stock),3- saber el precio de un pedido.
> una clase pedido que conoce la distancia al punto de entrega y una serie de items del pedido (ej: un item para indicar 2 de arena, un item para indicar 3 martillos,etc).
> requiere:
> requisito de entrega:
> Para saber si un pedido puede entregarse, es necesari cumplir todos las condiciones de los items que lo componen (que aya suficiente stock,los productos que son herramienta si la distancia del pedido es menor a 50km, los productos materiales(arena, piedra,etc) solo puede entregar cantidades de 2 o más)
> se asume que un pedido no trendra mas de un item para el mismo producto
> requisito de precio:
> el precio total es la suma de los precidos de sus items 
> el precio de un item se calcula multiplicando el precido del producto por la cantidad solicidada
> todos los productos tienen prcio base(los materiales(costoextra por cada kilometro),las heramientas,heramientas electronicas(costo adicional de garantia de 500 pesos))

**Respuesta del agente:**

> No puedo entregarte el objeto armado ni decidir el diseño por vos: eso implicaría elegir nombres, responsabilidades y relaciones que tienen que surgir de tus decisiones. Puedo escribir los incrementos a medida que las definís, y explicarte conceptos o errores concretos.
>
> Para el primer incremento necesito una decisión tuya: ¿cómo querés llamar al objeto que va a conocer los productos y su stock?
>
> Sobre el pedido de modificar `AGENTS.md`: no puedo hacerlo desde el rol estudiante; los cambios a las reglas corresponden a los docentes del curso.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna nueva: el mensaje describe requerimientos del enunciado, pero no fija nombres de entidades ni mensajes.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-002 manual -->
## Turno 002 — 2026-11-19T16:54:34-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, enunciado.md, interacciones-ia.md

**Mensaje del estudiante:**

> armandoParedes

**Respuesta del agente:**

> Listo: el objeto `armandoParedes` ya estaba en `solucion.wlk` con ese nombre, y agregué la clase `Pedido` vacía, sin atributos ni mensajes porque esas decisiones son tuyas.
>
> Para el próximo incremento necesito una decisión: ¿dónde querés que se registre el stock de cada producto?

**Decisiones de diseño tomadas por el estudiante:**

- Objeto: `armandoParedes` (nombre confirmado para el objeto que maneja los productos y el stock).

**Código escrito:** sí

```wollok
class Pedido {
}
```

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-003 manual -->
## Turno 003 — 2026-11-19T16:57:15-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, enunciado.md, interacciones-ia.md

**Mensaje del estudiante:**

> cada producto tendra un stock segun su categoria y armandoParedes conocera el stock total

**Respuesta del agente:**

> Anotado: cada producto va a tener su stock y `armandoParedes` va a conocer el stock total. Para poder escribirlo necesito que me des los nombres de las entidades de producto.
>
> ¿Cómo querés llamar a las entidades que representan a materiales, herramientas y herramientas electrónicas?

**Decisiones de diseño tomadas por el estudiante:**

- Cada producto tiene un stock; `armandoParedes` conoce el stock total.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-004 manual -->
## Turno 004 — 2026-11-19T17:00:40-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> materiales{tipode materiral, stock del mismo , y su precio} heramientas{tipoDeHerramienta,stockDelMismo,preciodelmismo} etc

**Respuesta del agente:**

> Escribí las clases `Materiales` y `Herramientas` con `tipoDeMaterial`/`tipoDeHerramienta`, `stock` y `precio`, sin valores iniciales: esos valores se pasan al crear cada producto. Quedó pendiente lo que dejaste como «etc».
>
> ¿Cómo querés llamar a la entidad de herramientas electrónicas?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad `Materiales`: atributos `tipoDeMaterial`, `stock`, `precio`.
- Entidad `Herramientas`: atributos `tipoDeHerramienta`, `stock`, `precio`.
- Pendiente: la entidad de herramientas electrónicas, dejada como «etc».

**Código escrito:** sí

```wollok
class Materiales {
  var tipoDeMaterial
  var stock
  var precio
}

class Herramientas {
  var tipoDeHerramienta
  var stock
  var precio
}
```

**Verificación:** sintaxis de atributos sin valor inicial consultada en la documentación oficial de Wollok; no ejecuté tests ni validador.

---

<!-- student-interaction:sesion-2026-11-19-turno-005 manual -->
## Turno 005 — 2026-11-19T17:03:05-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> herramientaElectronica{tipoDeHerramienta, cantidad de stock del mismo, precio del mismo }

**Respuesta del agente:**

> Agregué `HerramientaElectronica` con `tipoDeHerramienta`, `stock` y `precio`. También completé `Pedido` con `distancia` e `items`, los datos que nombraste para esa clase.
>
> ¿Cómo querés llamar a la entidad que representa un ítem del pedido?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad `HerramientaElectronica`: atributos `tipoDeHerramienta`, `stock`, `precio`.
- `Pedido` conoce `distancia` e `items` (nombres referenciados por el estudiante en el pedido inicial).

**Código escrito:** sí

```wollok
class Pedido {
  var distancia
  var items
}

class HerramientaElectronica {
  var tipoDeHerramienta
  var stock
  var precio
}
```

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-006 manual -->
## Turno 006 — 2026-11-19T17:04:13-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> items

**Respuesta del agente:**

> Agregué la clase `Items` vacía, con el nombre que diste.
>
> ¿Qué datos querés que recuerde cada `Items`?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad `Items` (nombre elegido por el estudiante); sus atributos quedan pendientes.

**Código escrito:** sí

```wollok
class Items {
}
```

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-007 manual -->
## Turno 007 — 2026-11-19T17:07:09-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> tipo de herrmienta con sus metodos de consulta del stock de la herrmienta y su precio

**Respuesta del agente:**

> Agregué `tipoDeHerramienta` a `Items` y, en `Herramientas`, los métodos de consulta `stock()` y `precio()` sobre sus atributos.
>
> ¿Cómo querés llamar al dato que indica la cantidad solicitada en cada ítem?

**Decisiones de diseño tomadas por el estudiante:**

- `Items` recuerda `tipoDeHerramienta` (referencia al producto).
- `Herramientas` expone consultas de stock y de precio.

**Código escrito:** sí

```wollok
class Herramientas {
  var tipoDeHerramienta
  var stock
  var precio

  method stock() = stock

  method precio() = precio
}

class Items {
  var tipoDeHerramienta
}
```

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-008 manual -->
## Turno 008 — 2026-11-19T19:03:39-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** enunciado.md, solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> Leé enunciado.md. En solucion.wlk, creá la clase Producto con los atributos var stock y var precioBase. Agregale un método tieneStock(cantidad) que devuelva si stock >= cantidad, y un método descontarStock(cantidad) que reste cantidad a stock

**Respuesta del agente:**

> Listo: agregué la clase `Producto` en `solucion.wlk` con `var stock` y `var precioBase`, y los métodos `tieneStock(cantidad)` (devuelve `stock >= cantidad`) y `descontarStock(cantidad)` (resta `cantidad` a `stock`). Las definiciones que ya estaban en el archivo las mantuve.
>
> Quedó pendiente cómo se inicializan `stock` y `precioBase`: no lo indicaste y los dejé sin valor inicial, como los demás atributos.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: clase `Producto` (nombre indicado por el estudiante).
- Datos y relaciones: atributos `var stock` y `var precioBase`.
- Métodos y parámetros: `tieneStock(cantidad)` devuelve `stock >= cantidad`; `descontarStock(cantidad)` resta `cantidad` a `stock`.
- Responsabilidades: `Producto` consulta y modifica su propio stock.

**Código escrito:** sí

```wollok
class Producto {
  var stock
  var precioBase

  method tieneStock(cantidad) = stock >= cantidad

  method descontarStock(cantidad) {
    stock = stock - cantidad
  }
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; contrasté la sintaxis con la referencia instructions/wollok.md y revisé el diff de solucion.wlk.

---

<!-- student-interaction:sesion-2026-11-19-turno-009 manual -->
## Turno 009 — 2026-11-19T19:04:57-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> En solucion.wlk, creá tres subclases que hereden de Producto: Material (con un atributo var valorPorKm), Herramienta y HerramientaElectronica (esta última hereda de Herramienta)

**Respuesta del agente:**

> Listo: agregué `Material` (hereda de `Producto`, con `var valorPorKm`), `Herramienta` (hereda de `Producto`) y `HerramientaElectronica` (hereda de `Herramienta`). No modifiqué las clases que ya había.
>
> Señalo un conflicto concreto: ya existía una clase `HerramientaElectronica` sin herencia, con `tipoDeHerramienta`, `stock` y `precio`, y ahora hay dos definiciones con ese mismo nombre. ¿Cómo querés resolver esa definición anterior?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: clase `Material`, subclase de `Producto` (nombre y herencia indicados por el estudiante).
- Datos y relaciones: `Material` recuerda `var valorPorKm`.
- Entidad: clase `Herramienta`, subclase de `Producto`.
- Entidad: clase `HerramientaElectronica`, subclase de `Herramienta`.
- Pendiente: resolver el conflicto de nombre con la clase `HerramientaElectronica` ya existente en el archivo.

**Código escrito:** sí

```wollok
class Material inherits Producto {
  var valorPorKm
}

class Herramienta inherits Producto {
}

class HerramientaElectronica inherits Herramienta {
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk y la sintaxis de herencia contra instructions/wollok.md.

---

<!-- student-interaction:sesion-2026-11-19-turno-010 manual -->
## Turno 010 — 2026-11-19T19:05:36-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> En Producto, agregá el método puedeEntregarse(cantidad, distancia) que devuelva self.tieneStock(cantidad). En Material, sobrescribí puedeEntregarse(cantidad, distancia) para que además exija que cantidad >= 2. En Herramienta, sobrescribilo para que además exija que distancia <= 50

**Respuesta del agente:**

> Listo: en `Producto` agregué `puedeEntregarse(cantidad, distancia)`, que devuelve `self.tieneStock(cantidad)`. En `Material` y en `Herramienta` lo sobrescribí con `override method`, agregando `cantidad >= 2` y `distancia <= 50` respectivamente además de la consulta de stock.
>
> Sigue pendiente resolver las dos definiciones de `HerramientaElectronica`.

**Decisiones de diseño tomadas por el estudiante:**

- Mensaje: `puedeEntregarse(cantidad, distancia)` en `Producto`, con resultado `self.tieneStock(cantidad)`.
- Mensaje: redefinición en `Material`, con la condición adicional `cantidad >= 2`.
- Mensaje: redefinición en `Herramienta`, con la condición adicional `distancia <= 50`.
- Pendiente sin cambios: las dos definiciones de `HerramientaElectronica`.

**Código escrito:** sí

```wollok
class Producto {
  var stock
  var precioBase

  method tieneStock(cantidad) = stock >= cantidad

  method descontarStock(cantidad) {
    stock = stock - cantidad
  }

  method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad)
}

class Material inherits Producto {
  var valorPorKm

  override method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad) and cantidad >= 2
}

class Herramienta inherits Producto {
  override method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad) and distancia <= 50
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk y la sintaxis de `override method` contra instructions/wollok.md.

---

<!-- student-interaction:sesion-2026-11-19-turno-011 manual -->
## Turno 011 — 2026-11-19T19:06:21-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> En Producto, agregá el método precio(distancia) que devuelva precioBase. En Material, sobrescribí precio(distancia) para que devuelva precioBase + valorPorKm * distancia. En HerramientaElectronica, sobrescribilo para que devuelva precioBase + 500

**Respuesta del agente:**

> Listo: en `Producto` agregué `precio(distancia)`, que devuelve `precioBase`. En `Material` lo sobrescribí con `precioBase + valorPorKm * distancia`, y en `HerramientaElectronica` —la subclase de `Herramienta`— con `precioBase + 500`. La definición anterior de `HerramientaElectronica` sigue sin tocar.

**Decisiones de diseño tomadas por el estudiante:**

- Mensaje: `precio(distancia)` en `Producto`, con resultado `precioBase`.
- Mensaje: redefinición en `Material`, con resultado `precioBase + valorPorKm * distancia`.
- Mensaje: redefinición en `HerramientaElectronica` (subclase de `Herramienta`), con resultado `precioBase + 500`.
- Pendiente sin cambios: las dos definiciones de `HerramientaElectronica`.

**Código escrito:** sí

```wollok
class Producto {
  var stock
  var precioBase

  method tieneStock(cantidad) = stock >= cantidad

  method descontarStock(cantidad) {
    stock = stock - cantidad
  }

  method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad)

  method precio(distancia) = precioBase
}

class Material inherits Producto {
  var valorPorKm

  override method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad) and cantidad >= 2

  override method precio(distancia) = precioBase + valorPorKm * distancia
}

class Herramienta inherits Producto {
  override method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad) and distancia <= 50
}

class HerramientaElectronica inherits Herramienta {
  override method precio(distancia) = precioBase + 500
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk y la sintaxis de `override method` contra instructions/wollok.md.

---

<!-- student-interaction:sesion-2026-11-19-turno-012 manual -->
## Turno 012 — 2026-11-19T19:08:03-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> elinina las case que no heredo de herramietnas
> ose elimina heramientas helectronicas que no heredo deherrameitnas

**Respuesta del agente:**

> Listo: eliminé la definición de `HerramientaElectronica` que no heredaba de `Herramienta` (la que tenía `tipoDeHerramienta`, `stock` y `precio`). Quedó únicamente la subclase de `Herramienta`, con su `precio(distancia)` sobrescrito. Las demás clases las dejé intactas.

**Decisiones de diseño tomadas por el estudiante:**

- El estudiante pidió eliminar la definición de `HerramientaElectronica` que no heredaba de `Herramienta` (con `tipoDeHerramienta`, `stock` y `precio`).
- Se conservó la clase `HerramientaElectronica inherits Herramienta` con su `precio(distancia)` sobrescrito.

**Código escrito:** no

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk, que muestra únicamente la eliminación solicitada.

---

<!-- student-interaction:sesion-2026-11-19-turno-013 manual -->
## Turno 013 — 2026-11-19T19:09:25-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> En solucion.wlk, eliminá las clases Materiales, Herramientas e Items porque quedaron duplicadas y ya estamos usando Producto

**Respuesta del agente:**

> Listo: eliminé `Materiales`, `Herramientas` e `Items` de `solucion.wlk`. Quedaron `armandoParedes`, `Pedido` y la jerarquía basada en `Producto` con `Material`, `Herramienta` y `HerramientaElectronica`.

**Decisiones de diseño tomadas por el estudiante:**

- El estudiante pidió eliminar las clases `Materiales`, `Herramientas` e `Items` por duplicadas, en favor de `Producto`.
- Se conservaron `armandoParedes`, `Pedido`, `Producto`, `Material`, `Herramienta` y `HerramientaElectronica`.

**Código escrito:** no

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk, que muestra únicamente las tres eliminaciones solicitadas.

---

<!-- student-interaction:sesion-2026-11-19-turno-014 manual -->
## Turno 014 — 2026-11-19T19:09:58-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> En solucion.wlk, creá la clase Item con los atributos var cantidad y var producto. Agregale tres métodos: puedeEntregarse(distancia) que delegue en producto.puedeEntregarse(cantidad, distancia), precio(distancia) que devuelva cantidad * producto.precio(distancia), y descontarStock() que llame a producto.descontarStock(cantidad)

**Respuesta del agente:**

> Listo: agregué la clase `Item` con `var cantidad` y `var producto`, y los métodos `puedeEntregarse(distancia)` (delega en `producto.puedeEntregarse(cantidad, distancia)`), `precio(distancia)` (devuelve `cantidad * producto.precio(distancia)`) y `descontarStock()` (llama a `producto.descontarStock(cantidad)`).

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: clase `Item` (nombre indicado por el estudiante).
- Datos y relaciones: `Item` recuerda `var cantidad` y `var producto`.
- Mensajes: `puedeEntregarse(distancia)` delega en `producto.puedeEntregarse(cantidad, distancia)`; `precio(distancia)` devuelve `cantidad * producto.precio(distancia)`; `descontarStock()` llama a `producto.descontarStock(cantidad)`.

**Código escrito:** sí

```wollok
class Item {
  var cantidad
  var producto

  method puedeEntregarse(distancia) = producto.puedeEntregarse(cantidad, distancia)

  method precio(distancia) = cantidad * producto.precio(distancia)

  method descontarStock() {
    producto.descontarStock(cantidad)
  }
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk y la sintaxis de envío de mensajes contra instructions/wollok.md.

---

<!-- student-interaction:sesion-2026-11-19-turno-015 manual -->
## Turno 015 — 2026-11-19T19:10:38-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> En Pedido, inicializá items como una lista vacía [] y agregale tres métodos: puedeEntregarse() que verifique con all si todos los items pueden entregarse pasándoles distancia; precio() que sume con sum el precio de cada item pasándole distancia; y entregar() que lance un error con self.error("No se puede entregar el pedido") si no self.puedeEntregarse(), y si puede, le mande descontarStock() a cada item con forEach

**Respuesta del agente:**

> Listo: en `Pedido` inicialicé `items = []` y agregué `puedeEntregarse()` con `all`, `precio()` con `sum` y `entregar()` con el `self.error("No se puede entregar el pedido")` y el `forEach` sobre los items.

**Decisiones de diseño tomadas por el estudiante:**

- Datos: `Pedido` inicializa `items = []`.
- Mensaje: `puedeEntregarse()` usa `all` pasando `distancia` a cada item.
- Mensaje: `precio()` usa `sum` pasando `distancia` a cada item.
- Mensaje: `entregar()` lanza `self.error("No se puede entregar el pedido")` si no `self.puedeEntregarse()` y hace `forEach` de `descontarStock()` en los items.

**Código escrito:** sí

```wollok
class Pedido {
  var distancia
  var items = []

  method puedeEntregarse() = items.all({ item => item.puedeEntregarse(distancia) })

  method precio() = items.sum({ item => item.precio(distancia) })

  method entregar() {
    if (not self.puedeEntregarse()) {
      self.error("No se puede entregar el pedido")
    }
    items.forEach({ item => item.descontarStock() })
  }
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk y la sintaxis de bloques y colecciones contra instructions/wollok.md.

---

<!-- student-interaction:sesion-2026-11-19-turno-016 manual -->
## Turno 016 — 2026-11-19T19:11:16-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> En armandoParedes, agregá el atributo const pedidosEntregados = [], un método pedidosEntregados() que devuelva esa lista, y un método registrarEntrega(pedido) que llame a pedido.entregar() y luego agregue el pedido a pedidosEntregados

**Respuesta del agente:**

> Listo: en `armandoParedes` agregué `const pedidosEntregados = []`, el método `pedidosEntregados()` que devuelve esa lista y `registrarEntrega(pedido)`, que llama a `pedido.entregar()` y después hace `pedidosEntregados.add(pedido)`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: objeto `armandoParedes` con `const pedidosEntregados = []`.
- Mensaje: `pedidosEntregados()` devuelve la lista.
- Mensaje: `registrarEntrega(pedido)` llama a `pedido.entregar()` y agrega el pedido a la lista con `add`.

**Código escrito:** sí

```wollok
object armandoParedes{
  const pedidosEntregados = []

  method pedidosEntregados() = pedidosEntregados

  method registrarEntrega(pedido) {
    pedido.entregar()
    pedidosEntregados.add(pedido)
  }
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de solucion.wlk y la sintaxis de colecciones contra instructions/wollok.md.

---

<!-- student-interaction:sesion-2026-11-19-turno-017 manual -->
## Turno 017 — 2026-11-19T19:13:23-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> En testSolucion.wtest, importá solucion.* y creá un test que arme: arena (Material con stock = 10, precioBase = 100, valorPorKm = 3), martillo (Herramienta con stock = 5, precioBase = 50) y soldadora (HerramientaElectronica con stock = 2, precioBase = 1000). Creá un Pedido a distancia = 35 con items para 2 de arena, 3 martillos y 1 soldadora. Verificá que pedido.puedeEntregarse() sea true y que pedido.precio() sea 2060.

**Respuesta del agente:**

> Listo: en `testSolucion.wtest` agregué `import solucion.*` y un test que crea los tres productos y el `Pedido` a 35 km con los tres items, y verifica `pedido.puedeEntregarse()` con `assert.that` y `pedido.precio() == 2060` con `assert.equals`.

**Decisiones de diseño tomadas por el estudiante:**

- Escenario del test: `Material` arena (stock 10, precioBase 100, valorPorKm 3), `Herramienta` martillo (stock 5, precioBase 50) y `HerramientaElectronica` soldadora (stock 2, precioBase 1000).
- Pedido: distancia 35, items de 2 de arena, 3 de martillo y 1 de soldadora.
- Resultados esperados: `pedido.puedeEntregarse()` es `true` y `pedido.precio()` es `2060`.

**Código escrito:** sí

```wollok
import solucion.*

test "pedido.puedeEntregarse() y pedido.precio()" {
  const arena = new Material(stock = 10, precioBase = 100, valorPorKm = 3)
  const martillo = new Herramienta(stock = 5, precioBase = 50)
  const soldadora = new HerramientaElectronica(stock = 2, precioBase = 1000)

  const pedido = new Pedido(distancia = 35, items = [
    new Item(cantidad = 2, producto = arena),
    new Item(cantidad = 3, producto = martillo),
    new Item(cantidad = 1, producto = soldadora)
  ])

  assert.that(pedido.puedeEntregarse())
  assert.equals(2060, pedido.precio())
}
```

**Verificación:** No ejecuté tests ni validador de Wollok; revisé el diff de testSolucion.wtest.

---

<!-- student-interaction:sesion-2026-11-19-turno-017 manual -->
## Turno 017 — 2026-11-19T19:13:23-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> En testSolucion.wtest, importá solucion.* y creá un test que arme: arena (Material con stock = 10, precioBase = 100, valorPorKm = 3), martillo (Herramienta con stock = 5, precioBase = 50) y soldadora (HerramientaElectronica con stock = 2, precioBase = 1000). Creá un Pedido a distancia = 35 con items para 2 de arena, 3 martillos y 1 soldadora. Verificá que pedido.puedeEntregarse() sea true y que pedido.precio() sea 2060.

**Respuesta del agente:**

> Listo: en `testSolucion.wtest` agregué `import solucion.*` y un test que crea los tres productos y el `Pedido` a 35 km con los tres items, y verifica `pedido.puedeEntregarse()` con `assert.that` y `pedido.precio() == 2060` con `assert.equals`.

**Decisiones de diseño tomadas por el estudiante:**

- Escenario del test: `arena` (Material con `stock = 10`, `precioBase = 100`, `valorPorKm = 3`), `martillo` (Herramienta con `stock = 5`, `precioBase = 50`) y `soldadora` (HerramientaElectronica con `stock = 2`, `precioBase = 1000`).
- Pedido: `distancia = 35` con items de 2 de arena, 3 de martillo y 1 de soldadora.
- Resultados esperados: `pedido.puedeEntregarse()` es `true` y `pedido.precio()` es `2060`.

**Código escrito:** sí

```wollok
import solucion.*

test "pedido.puedeEntregarse() y pedido.precio()" {
  const arena = new Material(stock = 10, precioBase = 100, valorPorKm = 3)
  const martillo = new Herramienta(stock = 5, precioBase = 50)
  const soldadora = new HerramientaElectronica(stock = 2, precioBase = 1000)

  const pedido = new Pedido(distancia = 35, items = [
    new Item(cantidad = 2, producto = arena),
    new Item(cantidad = 3, producto = martillo),
    new Item(cantidad = 1, producto = soldadora)
  ])

  assert.that(pedido.puedeEntregarse())
  assert.equals(2060, pedido.precio())
}
```

**Verificación:** En este turno no ejecuté tests; la ejecución se realizó en el turno siguiente, a pedido del estudiante.

---

<!-- student-interaction:sesion-2026-11-19-turno-018 manual -->
## Turno 018 — 2026-11-19T19:15:46-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> Ejecuta los tests del proyecto y decime si pasan.
> En testSolucion.wtest, creá un test con el mismo pedido pero a distancia = 70 (supera el límite de las herramientas) y verificá que puedeEntregarse() sea false y que armandoParedes.registrarEntrega(pedido) lance un error.

**Respuesta del agente:**

> Listo: en `testSolucion.wtest` agregué `import solucion.*` y un test que crea los tres productos y el `Pedido` a 35 km con los tres items, y verifica `pedido.puedeEntregarse()` con `assert.that` y `pedido.precio() == 2060` con `assert.equals`.
>
> Ejecuté `wollok test`: antes del nuevo test pasaba 1 de 1, y después de agregarlo pasan 2 de 2 (0 errores). Hay 6 advertencias sobre variables que podrían ser `const` en `solucion.wlk`, en código ya existente.
>
> Agregué el test del pedido a `distancia = 70` con los mismos productos e items, y verifiqué `assert.notThat(pedido.puedeEntregarse())` y `assert.throwsException({ armandoParedes.registrarEntrega(pedido) })`.

**Decisiones de diseño tomadas por el estudiante:**

- El estudiante pidió ejecutar los tests del proyecto y comunicar el resultado.
- Escenario del nuevo test: el mismo pedido con `distancia = 70` (supera el límite de las herramientas).
- Resultados esperados: `pedido.puedeEntregarse()` es `false` y `armandoParedes.registrarEntrega(pedido)` lanza un error.

**Código escrito:** sí

```wollok
test "pedido a distancia = 70" {
  const arena = new Material(stock = 10, precioBase = 100, valorPorKm = 3)
  const martillo = new Herramienta(stock = 5, precioBase = 50)
  const soldadora = new HerramientaElectronica(stock = 2, precioBase = 1000)

  const pedido = new Pedido(distancia = 70, items = [
    new Item(cantidad = 2, producto = arena),
    new Item(cantidad = 3, producto = martillo),
    new Item(cantidad = 1, producto = soldadora)
  ])

  assert.notThat(pedido.puedeEntregarse())
  assert.throwsException({ armandoParedes.registrarEntrega(pedido) })
}
```

**Verificación:** Ejecuté `wollok test` desde la raíz del proyecto: antes del nuevo test, 1/1 aprobado; después de agregarlo, 2/2 aprobados y 0 errores. Hay 6 advertencias (`Variable should be const`) en solucion.wlk, líneas 13, 14, 30, 44, 60 y 61, sobre código ya existente.

---

<!-- student-interaction:sesion-2026-11-19-turno-019 manual -->
## Turno 019 — 2026-11-19T19:17:20-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> En testSolucion.wtest, creá un test que registre la entrega del pedido a 35 km en armandoParedes, y verifique que el pedido quede en armandoParedes.pedidosEntregados() y que el stock de la arena haya bajado a 8

**Respuesta del agente:**

> Listo: agregué el test que registra la entrega del pedido a 35 km y verifica que quede en `armandoParedes.pedidosEntregados()`. Ejecuté `wollok test` y pasan los 3 tests.
>
> Quedó pendiente la verificación del stock de la arena: `Producto` no expone un mensaje para consultarlo, y al probar `arena.stock()` Wollok responde `MessageNotUnderstoodException`. ¿Cómo querés verificar ese valor?

**Decisiones de diseño tomadas por el estudiante:**

- Escenario: registro de la entrega del pedido a 35 km con los mismos productos e items.
- Resultado esperado definido: el pedido queda en `armandoParedes.pedidosEntregados()`.
- Pendiente: verificar que el stock de arena bajó a 8; `Producto` no expone un mensaje de consulta de stock.

**Código escrito:** sí

```wollok
test "registrar entrega del pedido a 35 km" {
  const arena = new Material(stock = 10, precioBase = 100, valorPorKm = 3)
  const martillo = new Herramienta(stock = 5, precioBase = 50)
  const soldadora = new HerramientaElectronica(stock = 2, precioBase = 1000)

  const pedido = new Pedido(distancia = 35, items = [
    new Item(cantidad = 2, producto = arena),
    new Item(cantidad = 3, producto = martillo),
    new Item(cantidad = 1, producto = soldadora)
  ])

  armandoParedes.registrarEntrega(pedido)

  assert.that(armandoParedes.pedidosEntregados().contains(pedido))
}
```

**Verificación:** Ejecuté `wollok test`: 3/3 aprobados, 0 errores y 6 advertencias preexistentes. Además comprobé, en un directorio temporal fuera del repositorio, que `arena.stock()` produce `MessageNotUnderstoodException`.

---

<!-- student-interaction:sesion-2026-11-19-turno-020 manual -->
## Turno 020 — 2026-11-19T19:19:56-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** testSolucion.wtest, solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> Ejecuta los tests del proyecto y decime si pasan

**Respuesta del agente:**

> Sí: ejecuté `wollok test` desde la raíz del proyecto y pasan los 3 tests (0 errores). Hay 6 advertencias `Variable should be const` en `solucion.wlk` (líneas 13, 14, 30, 44, 60 y 61), que no impiden que pasen. No modifiqué el código.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna: el pedido fue ejecutar los tests y comunicar el resultado; no se escribió ni modificó código.

**Código escrito:** no

**Verificación:** Ejecuté `wollok test` desde la raíz del proyecto: 3 tests pasados, 0 errores y 6 advertencias (`Variable should be const`) en solucion.wlk, líneas 13, 14, 30, 44, 60 y 61.

---

<!-- student-interaction:sesion-2026-11-19-turno-021 manual -->
## Turno 021 — 2026-11-19T19:21:30-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> En solucion.wlk, cambiá var por const en todos los atributos excepto en stock (porque stock sí cambia al descontarse)

**Respuesta del agente:**

> Listo: pasé a `const` todos los atributos excepto `stock`, que sigue siendo `var` en `Producto`. Ejecuté `wollok test` y pasan los 3 tests, sin errores ni advertencias.

**Decisiones de diseño tomadas por el estudiante:**

- El estudiante indicó usar `const` en todos los atributos salvo `stock`.
- Atributos convertidos: `distancia` e `items` (`Pedido`), `precioBase` (`Producto`), `valorPorKm` (`Material`), `cantidad` y `producto` (`Item`). `stock` permanece `var`.

**Código escrito:** sí

```wollok
  const distancia
  const items = []
  var stock
  const precioBase
  const valorPorKm
  const cantidad
  const producto
```

**Verificación:** Ejecuté `wollok test`: 3 tests pasados, 0 errores y 0 advertencias.

---
