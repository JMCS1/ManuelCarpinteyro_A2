// ============================================================
// Actividad 2 - Banca en línea "Banco Mexicano" (parte 1)
// Desarrollo de Aplicaciones Móviles IV
// Alumno: José Manuel Carpinteyro Sánchez
// ============================================================

// Saldo de la cuenta, inicia en cero
var saldo: Double = 0.0

// Lee una línea del teclado; regresa "" si no hay más datos
func leerTexto(_ mensaje: String) -> String {
    print(mensaje, terminator: "")
    return readLine() ?? ""
}

// Pregunta s/n y regresa true si el usuario contestó "s" o "S"
func preguntarSiNo(_ mensaje: String) -> Bool {
    while true {
        let respuesta = leerTexto(mensaje)
        if respuesta == "s" || respuesta == "S" { return true }
        if respuesta == "n" || respuesta == "N" || respuesta == "" { return false }
        print("Respuesta no válida, escriba s o n.")
    }
}

// Opción 1: realiza uno o varios depósitos
func depositar() {
    repeat {
        let texto = leerTexto("Ingresa la cantidad a depositar: ")
        if let cantidad = Double(texto), cantidad > 0 {
            saldo += cantidad
            print("Depósito realizado por $\(cantidad)")
        } else {
            print("Cantidad no válida.")
        }
    } while preguntarSiNo("¿Deseas realizar otro depósito? s/S n/N: ")
}

// Muestra el menú principal y regresa la opción elegida
func mostrarMenu() -> String {
    print("")
    print("Banco Mexicano")
    print("")
    print("1. Depósito")
    print("2. Retiro")
    print("3. Saldo")
    print("4. Salir")
    print("")
    return leerTexto("Elige el número de la opción: ")
}

// Programa principal
var continuar = true
while continuar {
    let opcion = mostrarMenu()
    switch opcion {
    case "1":
        depositar()
        continuar = preguntarSiNo("¿Deseas continuar con otra operación? s/S n/N: ")
    case "2", "3":
        print("Esta opción estará disponible en la siguiente versión.")
    case "4", "":
        continuar = false
    default:
        print("Opción no válida.")
    }
}
print("Cerrando sesión de cuenta, vuelva pronto...")
