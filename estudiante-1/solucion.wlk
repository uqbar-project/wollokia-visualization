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
