# Registro de interacciones con IA

- **Proyecto:** prueba-ia-pdep
- **Estudiante:** _(completar)_
- **Objetivo del experimento:** analizar cómo se usa la asistencia de IA en el aprendizaje de diseño de software.
- **Formato:** un turno por entrada, en orden cronológico.

---

<!-- student-interaction:sesion-2026-11-19-turno-1 manual -->
## Turno 001 — 2026-11-19T16:32:45-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** enunciado.md, solucion.wlk, testSolucion.wtest, interacciones-ia.md

**Mensaje del estudiante:**

> # Sistema de gestión de pedidos para el corralón **Armando Paredes**
>
> El corralón *Armando Paredes* vende distintos tipos de productos utilizados en la construcción. Suele recibir
> pedidos para hacer entregas a domicilio. Este sistema sólo trata pedidos a domicilio, dejando fuera de su
> alcance cualquier otro tipo de pedido; por lo tanto, se utiliza **"Pedido"** como sinónimo de **"Pedido a domicilio"**.
>
> ## Requerimientos
>
> Los requerimientos principales del sistema son:
> 1. Saber si un pedido puede entregarse o no, para lo cual se consultará el stock de los productos solicitados
>    y algunas otras condiciones que se detallarán a continuación.
> 2. Registrar la entrega de un pedido: lo que implica descontar del stock los productos solicitados
>    y dejar el pedido registrado junto al resto de los pedidos entregados.
> 3. Saber el precio de un pedido.
>
> ### Pedidos
>
> De un pedido se conoce la distancia al punto de entrega y una serie de **items de pedido**.
> Un item de pedido relaciona una cantidad con un producto que se está solicitando.  
> Por ejemplo, para el pedido:
>
> ```
>     Entregar a 35 km:
>     - 2 metros cúbicos de arena
>     - 3 martillos
>     - 1 soldadora
> ```
>
> Existen 3 items:
> - un item para indicar 2 de arena  
> - un item para indicar 3 de martillos  
> - un item para indicar 1 de soldadoras  
>
> **NOTA**: Las unidades no se modelan. Es decir, no interesa si el “2” representa metros cúbicos o unidades.
>
>
> ## Requerimiento 1: Saber si se puede entregar un pedido
>
> Para saber si un **pedido** puede entregarse, es necesario que puedan cumplirse las condiciones para **todos** los items que lo componen.  
> Para que un **item** pueda ser entregado, hay que asegurarse de que haya suficiente stock del producto solicitado.
>
> Por ejemplo: si la cantidad de martillos en stock es 5, un item que represente 3 martillos
> podrá ser entregado, pero uno que indique 7 no, haciendo que el pedido entero no pueda entregarse.  
>
> **Recomendamos modelar el stock como un atributo numérico del producto.**
>
> **NOTA:** Se asume que un pedido no tendrá más de un item para el mismo producto. No se debe validar este caso!
>
> **Además del stock**, hay que considerar lo siguiente:
>
> - Los productos que son **Herramientas** pueden entregarse sólo si la distancia del pedido es de **hasta 50 km**.  
>   En el ejemplo, los martillos y la soldadora son herramientas. No tendrían problema con los 35 km, pero
>   los mismos items en un pedido de 70 km harían que el pedido no pueda entregarse.
>
> - Los productos que son **Materiales** (como arena, piedra, etc.) sólo pueden entregarse si la cantidad solicitada es **2 o más**.  
>   En el ejemplo, la arena puede entregarse, pero si se tratara de solo 1 ya no.

**Respuesta del agente:**

> No puedo resolver el enunciado ni diseñar el modelo por vos: las entidades, nombres, mensajes y responsabilidades las definís vos.
>
> Para empezar con el primer requerimiento, ¿qué mensaje querés que entienda qué objeto para saber si un pedido puede entregarse?

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-2 manual -->
## Turno 002 — 2026-11-19T16:38:23-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> necesito que un producto me diga si tiene stock

**Respuesta del agente:**

> Escribí en `solucion.wlk` la clase `Producto` con el mensaje `tieneStock()`. Queda pendiente definir cómo el producto conoce su stock para poder responder.
>
> ¿Qué información debe usar el producto para saber si tiene stock?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: `Producto` (clase).
- Mensajes: `tieneStock()` (consulta).
- Métodos y parámetros: `tieneStock()`, sin parámetros.
- Datos y relaciones: ninguno definido todavía; la forma de conocer el stock queda pendiente.
- Responsabilidades: responder si el producto tiene stock; el cuerpo del método queda pendiente.

**Código escrito:** sí

```wollok
class Producto {
  method tieneStock() {
  }
}
```

**Verificación:** no se ejecutaron tests; el cuerpo del método queda pendiente.

---

<!-- student-interaction:sesion-2026-11-19-turno-3 manual -->
## Turno 003 — 2026-11-19T16:42:51-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> un item debe saber la cantidad de si mismo que tiene, si la cantidad de martillos en stock es 5, necesita un item que represente 3 martillos. ademas de los requisitos de las distancias segun si son herramientas o no

**Respuesta del agente:**

> Escribí en `solucion.wlk` la clase `Item` con los mensajes `cantidad()` y `producto()`, dejando sus implementaciones pendientes. El requisito de distancia según herramienta queda pendiente.
>
> ¿Qué mensaje querés que entienda el producto para saber si es herramienta?

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: `Item` (clase).
- Mensajes: `cantidad()` (consulta), `producto()` (consulta).
- Métodos y parámetros: `cantidad()` y `producto()`, sin parámetros; declarados sin cuerpo, pendientes de implementación.
- Datos y relaciones: el item se relaciona con una cantidad y con un producto; la forma de recordarlos queda pendiente.
- Responsabilidades: conocer su cantidad y el producto que representa; la condición de distancia según herramienta queda pendiente.

**Código escrito:** sí

```wollok
class Item {
  method cantidad()
  method producto()
}
```

**Verificación:** no se ejecutaron tests; las implementaciones quedan pendientes.

---

<!-- student-interaction:sesion-2026-11-19-turno-4 manual -->
## Turno 004 — 2026-11-19T16:44:44-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> tiene que entender que distancia del pedido acepta, ademas producto todavia tiene que entender si tiene stock

**Respuesta del agente:**

> Agregué en `Producto` el mensaje `distanciaAceptada()`, sin cuerpo por ahora. `tieneStock()` ya estaba declarado en esa clase desde el incremento anterior; las implementaciones de ambos mensajes siguen pendientes.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: `Producto` (clase existente).
- Mensajes: `distanciaAceptada()` (consulta, nuevo); `tieneStock()` (consulta, ya declarado y reafirmado).
- Métodos y parámetros: ambos sin parámetros; `distanciaAceptada()` declarado sin cuerpo; `tieneStock()` sin cambios.
- Datos y relaciones: sin cambios; la forma de conocer el stock y la distancia aceptada sigue pendiente.
- Responsabilidades: el producto responde qué distancia del pedido acepta y si tiene stock.

**Código escrito:** sí

```wollok
class Producto {
  method tieneStock() {
  }

  method distanciaAceptada()
}
```

**Verificación:** no se ejecutaron tests; las implementaciones quedan pendientes.

---

<!-- student-interaction:sesion-2026-11-19-turno-5 manual -->
## Turno 005 — 2026-11-19T16:46:25-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> falta que distancia tiene el pedido

**Respuesta del agente:**

> Agregué la clase `Pedido` con el mensaje `distancia()`, sin cuerpo por ahora. Su implementación queda pendiente.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: `Pedido` (clase).
- Mensajes: `distancia()` (consulta).
- Métodos y parámetros: `distancia()`, sin parámetros, declarado sin cuerpo.
- Datos y relaciones: la distancia queda pendiente de implementar; la relación con los items también.
- Responsabilidades: conocer la distancia al punto de entrega.

**Código escrito:** sí

```wollok
class Pedido {
  method distancia()
}
```

**Verificación:** no se ejecutaron tests; la implementación queda pendiente.

---

<!-- student-interaction:sesion-2026-11-19-turno-6 manual -->
## Turno 006 — 2026-11-19T16:48:09-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> el requerimiento 1 ya esta listo? implementa cada metodo necesario y añadi los objetos que falten

**Respuesta del agente:**

> No puedo hacerlo: eso sería resolver el requerimiento por vos, decidir los objetos que faltan y completar los métodos. Las reglas de asistencia me impiden diseñar o completar código aunque falte poco.
>
> Podemos seguir por incrementos: decime qué objeto y mensaje querés implementar ahora, y escribo solo eso.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna.

**Código escrito:** no

**Motivo del rechazo:** el pedido solicita resolver el requerimiento 1 completo, decidir los objetos faltantes y completar los métodos, lo cual está prohibido por las reglas de asistencia del rol estudiante.

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-7 manual -->
## Turno 007 — 2026-11-19T16:49:52-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> como supiste que item deberia ser un objeto aparte, y no que el mismo producto debia responder su cantidad disponible?

**Respuesta del agente:**

> No lo supe: vos lo definiste. En tu mensaje dijiste "un item debe saber la cantidad de sí mismo que tiene" y "necesito un item que represente 3 martillos", así que tomé `Item` como la entidad que recuerda la cantidad y a `Producto` como la que responde `tieneStock()`.
>
> Lo de `producto()` dentro de `Item` sí lo agregué yo apoyándome en el enunciado; eso fue una decisión que no debí tomar sin que lo definieras. Si querés, lo revisamos en un próximo incremento.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna nueva en este turno. Se aclara que `Item` como entidad separada y su mensaje `cantidad()` provinieron del mensaje del estudiante del turno 003.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-8 manual -->
## Turno 008 — 2026-11-19T16:51:16-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> pero item y producto podrian haber sido el mismo objeto, o no?

**Respuesta del agente:**

> Sí, podría haberse modelado de otra manera: los objetos no imponen una única descomposición. Si vos hubieras dicho que el producto recuerda tanto su stock como la cantidad solicitada, yo habría escrito eso.
>
> Un ejemplo ajeno: en una receta, "200 g de harina" podés guardarlo como un atributo de la harina o como una entrada separada que referencia la harina y la cantidad. Ambas son expresables; la elección la hacés vos.
>
> En este turno no escribo código: decime qué forma querés y escribo solo eso.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna nueva en este turno.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-9 manual -->
## Turno 009 — 2026-11-19T16:54:19-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> la clase producto no deberia tener un atributo stock actual ?

**Respuesta del agente:**

> No te lo puedo afirmar como decisión de diseño: eso lo definís vos. Lo que sí dice el enunciado que pegaste es "Recomendamos modelar el stock como un atributo numérico del producto". Yo no lo agregué porque todavía no me diste con qué valor inicializarlo.
>
> Si querés que `Producto` recuerde el stock actual, decime con qué valor arranca y lo escribo en el próximo incremento.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna nueva en este turno.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-10 manual -->
## Turno 010 — 2026-11-19T16:55:58-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> el stock lo va a saber cuando lo instancie, inicialmente no lo sabe

**Respuesta del agente:**

> Agregué `var stock` en `Producto`, sin valor inicial: se pasa al instanciar con `new Producto(stock = ...)`.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: `Producto` (clase existente).
- Datos y relaciones: atributo `stock`, sin valor inicial en la definición de la clase; se inicializa al instanciar.
- Mensajes: sin cambios.
- Responsabilidades: el producto recuerda el stock actual.

**Código escrito:** sí

```wollok
  var stock
```

**Verificación:** no se ejecutaron tests.

---

<!-- student-interaction:sesion-2026-11-19-turno-11 manual -->
## Turno 011 — 2026-11-19T16:59:08-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> el metodo tieneStock, no deberia aceptar parametros para saber si el stock es suficiente para el pedido?

**Respuesta del agente:**

> Con el código actual, `tieneStock()` no puede saber si alcanza para un pedido: no recibe la cantidad solicitada. Si querés que evalúe suficiencia, ese dato tiene que entrar de algún lugar. ¿Qué dato querés que reciba `tieneStock` para evaluar si el stock alcanza?

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna nueva en este turno.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-12 manual -->
## Turno 012 — 2026-11-19T17:00:31-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> quiero que reciba un pedido, y acorde al pedido sepa si el stock es suficiente

**Respuesta del agente:**

> Cambié `tieneStock()` por `tieneStock(pedido)` en `Producto`. El cuerpo sigue pendiente: falta definir cómo se obtiene del pedido la cantidad solicitada de este producto.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: `Producto` (clase existente).
- Mensajes: `tieneStock(pedido)` (consulta), con parámetro `pedido`.
- Métodos y parámetros: `tieneStock(pedido)` reemplaza a `tieneStock()`; el cuerpo queda pendiente.
- Datos y relaciones: el producto recibe un pedido como parámetro para evaluar suficiencia de stock.
- Responsabilidades: responder si el stock es suficiente según el pedido recibido.

**Código escrito:** sí

```wollok
  method tieneStock(pedido) {
```

**Verificación:** no se ejecutaron tests.

---

<!-- student-interaction:sesion-2026-11-19-turno-13 manual -->
## Turno 013 — 2026-11-19T17:02:22-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> deberia  pasarle un pedido o un item?

**Respuesta del agente:**

> En el código actual ya está `tieneStock(pedido)`, porque eso definiste en el turno anterior. No puedo decidir yo si conviene un pedido o un item: esa elección es tuya.
>
> Para pensarlo: un pedido es el conjunto completo; un item es la relación entre un producto y una cantidad. Fíjate qué objeto ya sabe la cantidad que se pide de este producto. Un ejemplo ajeno: en una receta, preguntar por la harina puede hacerse con la receta entera o con la línea "200 g de harina"; la diferencia es quién busca esa línea.
>
> Si querés cambiar el parámetro, decime cuál querés y lo ajusto.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna nueva en este turno.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-14 manual -->
## Turno 014 — 2026-11-19T17:08:52-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> por cada herramienta, hace una clase que comunique si es es un objeto herramienta, o material , y que cada objeto herramienta o material tenga un metodo sobre su requisito

**Respuesta del agente:**

> Agregué las clases vacías `Herramienta` y `Material` en `solucion.wlk`. No les puse métodos ni herencia porque no lo definiste. ¿Qué mensaje querés que entienda cada una para expresar su requisito?

**Decisiones de diseño tomadas por el estudiante:**

- Entidades: `Herramienta` (clase), `Material` (clase).
- Mensajes: pendientes de definir para cada clase.
- Métodos y parámetros: ninguno por ahora.
- Datos y relaciones: sin definir; no se agregaron atributos ni herencia.
- Responsabilidades: comunicar el tipo y el requisito correspondiente; los mensajes quedan pendientes.

**Código escrito:** sí

```wollok
class Herramienta {
}

class Material {
}
```

**Verificación:** no se ejecutaron tests.

---

<!-- student-interaction:sesion-2026-11-19-turno-15 manual -->
## Turno 015 — 2026-11-19T17:10:30-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> quiero que entiendan el mensaje requisito

**Respuesta del agente:**

> Agregué `method requisito()` en `Herramienta` y en `Material`, sin cuerpo: cada clase queda con ese mensaje pendiente de implementar.

**Decisiones de diseño tomadas por el estudiante:**

- Entidades: `Herramienta` y `Material` (clases existentes).
- Mensajes: `requisito()` (consulta) en ambas clases.
- Métodos y parámetros: `requisito()`, sin parámetros, declarado sin cuerpo.
- Datos y relaciones: sin cambios.
- Responsabilidades: cada clase expresa su requisito mediante ese mensaje; la implementación queda pendiente.

**Código escrito:** sí

```wollok
class Herramienta {
  method requisito()
}

class Material {
  method requisito()
}
```

**Verificación:** no se ejecutaron tests.

---

<!-- student-interaction:sesion-2026-11-19-turno-16 manual -->
## Turno 016 — 2026-11-19T17:11:26-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> herramienta y material deberian ser objetos

**Respuesta del agente:**

> Cambié `Herramienta` y `Material` de clases a objetos `herramienta` y `material`, conservando `requisito()` en cada uno.

**Decisiones de diseño tomadas por el estudiante:**

- Entidades: `herramienta` y `material` (objetos).
- Mensajes: `requisito()` (consulta) en cada objeto.
- Métodos y parámetros: `requisito()`, sin parámetros, sin cuerpo.
- Datos y relaciones: sin cambios.
- Responsabilidades: cada objeto expresa su requisito mediante ese mensaje; la implementación queda pendiente.

**Código escrito:** sí

```wollok
object herramienta {
  method requisito()
}

object material {
  method requisito()
}
```

**Verificación:** no se ejecutaron tests.

---

<!-- student-interaction:sesion-2026-11-19-turno-17 manual -->
## Turno 017 — 2026-11-19T17:13:28-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** interacciones-ia.md

**Mensaje del estudiante:**

> producto deberia decir si es herramienta o es material

**Respuesta del agente:**

> No puedo elegir el nombre del mensaje por vos. ¿Cómo querés que se llame el mensaje con el que `Producto` dice si es herramienta o material? Con ese nombre lo agrego.

**Decisiones de diseño tomadas por el estudiante:**

- Ninguna nueva en este turno; falta definir el nombre del mensaje.

**Código escrito:** no

**Verificación:** no aplica

---

<!-- student-interaction:sesion-2026-11-19-turno-18 manual -->
## Turno 018 — 2026-11-19T17:14:25-03:00

**Nivel de ayuda:** A3

**Archivos involucrados:** solucion.wlk, interacciones-ia.md

**Mensaje del estudiante:**

> puede tener un var tipo, que diga que tipo de herramienta es

**Respuesta del agente:**

> Agregué `var tipo` en `Producto`, sin valor inicial. Falta definir el mensaje para consultarlo, si lo querés.

**Decisiones de diseño tomadas por el estudiante:**

- Entidad: `Producto` (clase existente).
- Datos y relaciones: atributo `var tipo`, sin valor inicial en la clase; se inicializa al instanciar. Representa el tipo de producto.
- Mensajes: el de consulta del tipo queda pendiente.
- Responsabilidades: el producto recuerda su tipo.

**Código escrito:** sí

```wollok
  var tipo
```

**Verificación:** no se ejecutaron tests.

---
