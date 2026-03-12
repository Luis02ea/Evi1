import SwiftUI

struct Actividad1View: View {
    @State private var nombre: String = ""
    @State private var edad: String = ""
    @State private var color: String = ""
    @State private var mostrarResultado = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Datos Personales")
                    .font(.title2.bold())
                    .padding(.top)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Nombre completo:")
                        .font(.subheadline).foregroundColor(.secondary)
                    TextField("Escribe tu nombre", text: $nombre)
                        .textFieldStyle(.roundedBorder)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Edad:")
                        .font(.subheadline).foregroundColor(.secondary)
                    TextField("Escribe tu edad", text: $edad)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.numberPad)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Color favorito:")
                        .font(.subheadline).foregroundColor(.secondary)
                    TextField("Escribe tu color favorito", text: $color)
                        .textFieldStyle(.roundedBorder)
                }

                Button("Mostrar resultados") {
                    mostrarResultado = true
                }
                .buttonStyle(.borderedProminent)
                .disabled(nombre.isEmpty || edad.isEmpty || color.isEmpty)

                if mostrarResultado {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Resultados:")
                            .font(.headline)
                        Text("Tu nombre es: \(nombre)")
                        Text("Tu edad es: \(edad)")
                        Text("Tu color favorito es: \(color)")
                    }
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(12)
                }
            }
            .padding()
        }
        .navigationTitle("Actividad 1")
        .navigationBarTitleDisplayMode(.inline)
    }
}
