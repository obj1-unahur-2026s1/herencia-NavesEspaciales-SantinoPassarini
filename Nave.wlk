class Nave {
    
    var velocidad = 0
    
    var direccion = 0

    var combustible = 0
    
    method acelerar(cuanto) {
        velocidad = (velocidad + cuanto).min(100000)
    }

    method desacelerar(cuanto) {
        velocidad = (velocidad - cuanto).max(0)
    }

    method irHaciaElSol() {
        direccion = 10
    }

    method escaparDelSol() {
        direccion = -10
    }

    method ponerParaleloAlSol() {
        direcccion = 0
    }

    method acercarseUnPocoAlSol() {
        direccion = (direccion + 1).min(10)
    }

    method alejarseUnPocoAlSol() {
        direccion = (direccion - 1).max(-10)
    }

    method cargarCombustible(unValor) {
        combustible += unValor
    }

    method prepararViaje() {
        self.cargarCombustible(30000)
        self.acelerar(5000)
    }

    method estaTranquila() {
        return combustible >= 4000 and
        velocidad <= 12000 and
        self.condicionAdicional()
    }

    method condicionAdicional()

    method recibirAmenaza() {
        self.escapar()
        self.avisar()
    }

    method escapar()

    method avisar()

    method estaDeRelajo() {
        return
        self.estaTranquila() and
        self.tienePocaActividad()
    }

    method tienePocaActividad() = true // como solo hay dos que cumplen, es preferible no hacer n método abstracto y que las que no tienen algo particular solo devuelvan true
}

class NaveBaliza inherits Nave {

    var baliza

    cambioDeColor = false

    method cambiarColorDeBaliza(colorNuevo) {
        baliza = colorNuevo
        cambioColor = true
    }

    method baliza() {
        return baliza
    }

    override method prepararViaje() {
        super()
        self.cambiarColorDeBaliza("verde")
        self.ponerParaleloAlSol()
    }

    override method condicionAdicional() {
        return baliza != "rojo"
    }

    override method escapar() {
        self.irHaciaElSol()
    }

    override method avisar() {
        self.cambiarColorDeBaliza("rojo")
    }

    override method tienePocaActividad() = cambioDeColor
}

class NavePasajeros inherits Nave {
    
    const pasajeros

    var comida

    var bebida

    var cantidadRacionesServidas = 0

    method cargarComida(unValor) {
        comida += unValor
    }

    method consumirComida(unValor) {
        comida = (comida - unValor).max(0)
        cantidadRacionesServidas += unValor
    }

    method cargarBebida(unValor) {
        bebida += unValor
    }

    method consumirBebida(unValor) {
        bebida = (bebida - unValor).max(0)
    }

    override method prepararViaje() {
        super()
        self.cargarComida(4 * pasajeros)
        self.cargarBebida(6 * pasajeros)
        self.acercarseUnPocoAlSol()  
    }

    override method condicionAdicional() = true

    override method escapar() {
        self.acelerar(velocidad)
    }

    override method avisar() {
        self.consumirComida(pasajeros)
        self.consumirBebida(pasajeros * 2)
    }

    override method tienePocaActividad() {
        return cantidadRacionesServidas < 50
    }
}

class NaveDeCombate inherits Nave {

    var estaVisible = true

    var misilesDesplegados = false

    const mensajes = []

    method ponerseVisible() {estaVisible = true}
    method ponerseInvisible() {estaVisible = false}
    method estaInvisible() = !estaVisible
    
    method desplegarMisiles() {misilesDesplegados = true}
    method replegarMisiles() {misilesDesplegados = false}
    method misilesDesplegados() = misilesDesplegados

    method emitirMensaje(unMensaje) {mensajes.add(unMensaje)}
    method mensajesEmitidos() = mensajes
    method primerMensajeEmitido() = mensajes.first()
    method ultimoMensajeEmitido() = mensajes.last()
    method esEscueta() = mensajes.any({m => m m.lenght() > 30})

    override method prepararViaje() {
        super()
        self.ponerseInvisible()
        self.replegarMisiles()
        self.acelerar(15000)
        self.emitirMensaje("Saliendo en mision")
    }

    override method condicionAdicional() = not misilesDesplegados

    override method escapar() {
        self.acercarseUnPocoAlSol()
        self.acercarseUnPocoAlSol()
    }

    override method avisar() {
        self.emitirMensaje("Amenaza recibida")
    }
}

class NaveHospital inherits NavePasajeros {

    var tienePreparadosQuirofanos = false

    method prepararQuirofanos() {tienePreparadosQuirofanos = true}

    method inhabilitarQuirofanos() {tienePreparadosQuirofanos = false}

    method tienePreparadosQuirofanos() = tienePreparadosQuirofanos

    override method condicionAdicional() {
        return not tienePreparadosQuirofanos
    }

    override method recibirAmenaza() {
        super()
        self.prepararQuirofanos()
    }
}

class NaveDeCombateSigilosa inherits NaveDeCombate {

    override method condicionAdicional() {
        return super() and estaVisible
    }

    override method escapar() {
        super()
        self.desplegarMisiles()
        self.ponerseInvisible()
    }
}