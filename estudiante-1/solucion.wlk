object armandoParedes{
  const pedidosEntregados = []

  method pedidosEntregados() = pedidosEntregados

  method registrarEntrega(pedido) {
    pedido.entregar()
    pedidosEntregados.add(pedido)
  }
}

class Pedido {
  const distancia
  const items = []

  method puedeEntregarse() = items.all({ item => item.puedeEntregarse(distancia) })

  method precio() = items.sum({ item => item.precio(distancia) })

  method entregar() {
    if (not self.puedeEntregarse()) {
      self.error("No se puede entregar el pedido")
    }
    items.forEach({ item => item.descontarStock() })
  }
}

class Producto {
  var stock
  const precioBase

  method tieneStock(cantidad) = stock >= cantidad

  method descontarStock(cantidad) {
    stock = stock - cantidad
  }

  method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad)

  method precio(distancia) = precioBase
}

class Material inherits Producto {
  const valorPorKm

  override method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad) and cantidad >= 2

  override method precio(distancia) = precioBase + valorPorKm * distancia
}

class Herramienta inherits Producto {
  override method puedeEntregarse(cantidad, distancia) = self.tieneStock(cantidad) and distancia <= 50
}

class HerramientaElectronica inherits Herramienta {
  override method precio(distancia) = precioBase + 500
}

class Item {
  const cantidad
  const producto

  method puedeEntregarse(distancia) = producto.puedeEntregarse(cantidad, distancia)

  method precio(distancia) = cantidad * producto.precio(distancia)

  method descontarStock() {
    producto.descontarStock(cantidad)
  }
}