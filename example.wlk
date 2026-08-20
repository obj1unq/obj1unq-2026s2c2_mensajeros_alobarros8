/** First Wollok example */
object paquete {
  var estaPago = false
  var destino = laMatrix 

  // cambiar el destino del paquete 
  method destino(_destino) {
    destino = _destino
  }

  // delega el precio al objeto destino
  method precio() {
    return destino.precioDeEnvio()
  }

  // aplica un efecto colateral cambiando el estado interno
  method pagar() {
    estaPago = true
  }

  
  method estaPago() {
    return estaPago
  }
    //valida que esté pago Y que el destino acepte al mensajero
   method puedeSerEntregadoPor(mensajero) {
    return self.estaPago() and destino.dejaPasar(mensajero)
  }
}

object laMatrix {
  method precioDeEnvio() = 500
  method dejaPasar(mensajero) = mensajero.puedeLlamar()
}

object puenteDeBrooklyn {
  method precioDeEnvio() {
    return 150
    } 
  method dejaPasar(mensajero) {
    return mensajero.peso() <= 1000
    } 
    
}

object jeanGray {
  const peso = 65
  method peso() {
    return peso
  }
  method puedeLlamar() = true
}

object neo {
  const peso = 0
  var tieneCredito = true //  para recordar si tiene crédito

  method tieneCredito(_tieneCredito) { 
    tieneCredito = _tieneCredito 
    }
  method peso() {
      return peso
  }
  method puedeLlamar() {
    return tieneCredito
  }
}

object saraConnor {
  var pesoPropio = 70 
  var vehiculo = moto // Vehículo inicial 

  method pesoPropio(_peso) { 
    pesoPropio = _peso
     }
  method vehiculo(_vehiculo) { 
    vehiculo = _vehiculo
     }

  
  method peso() {
   return pesoPropio + vehiculo.peso()
  } 
  method puedeLlamar() = false
}

object moto {
  const peso = 100
  method peso(){
    return peso
  }
}

object camion {
  
  var acoplados = 0
  method acoplados(_acoplados) { 
    acoplados = _acoplados 
    }
  method peso() {
    500 + (acoplados * 500)
  } 
}