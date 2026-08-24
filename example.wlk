/** First Wollok example */
object paquete {
  var estaPago = false
  var destino = laMatrix // Destino configurable, por defecto Matrix

  // Permite cambiar el destino del paquete (Setter)
  method destino(_destino) {
    destino = _destino
  }

  // Consulta calculada: delega el precio al objeto destino (Polimorfismo)
  method precio() {
    return destino.precioDeEnvio()
  }

  // Orden: aplica un efecto colateral cambiando el estado interno
  method pagar() {
    estaPago = true
  }

  // Consulta recordada (Getter)
  method estaPago() {
    return estaPago
  }
    // Nueva consulta: valida que esté pago Y que el destino acepte al mensajero
   method puedeSerEntregadoPor(mensajero) {
    return self.estaPago() and destino.dejaPasar(mensajero)
  }
}

object laMatrix {
  method precioDeEnvio() = 500
  method dejaPasar(mensajero) = mensajero.puedeLlamar()
}

object puenteDeBrooklyn {
  method precioDeEnvio() = 150
  method dejaPasar(mensajero) = mensajero.peso() <= 1000
}

object jeanGray {
  method peso() = 65
  method puedeLlamar() = true
}

object neo {
  var tieneCredito = true // Atributo para recordar si tiene crédito

  method tieneCredito(_tieneCredito) { tieneCredito = _tieneCredito }
  method peso() = 0
  method puedeLlamar() = tieneCredito
}

object saraConnor {
  var pesoPropio = 70 // Peso propio inicial configurable
  var vehiculo = moto // Vehículo inicial (relación por atributo)

  method pesoPropio(_peso) { pesoPropio = _peso }
  method vehiculo(_vehiculo) { vehiculo = _vehiculo }

  // El peso se calcula sumando su peso propio y el del vehículo asignado
  method peso() = pesoPropio + vehiculo.peso()
  method puedeLlamar() = false
}

object moto {
  method peso() = 100
}

object camion {
  var acoplados = 0
  method acoplados(_acoplados) { acoplados = _acoplados }
  method peso() = 500 + (acoplados * 500)
}