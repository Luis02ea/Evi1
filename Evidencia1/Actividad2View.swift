import SwiftUI
import PhotosUI

struct Actividad2View: View {
    @State private var edad: Double = 0
    @State private var opacidad: Double = 1
    @State private var mostrarImagen = true
    @State private var colorFondo = Color.white
    @State private var imagenSeleccionada: PhotosPickerItem?
    @State private var imagen: Image?

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                if mostrarImagen {
                    (imagen ?? Image(systemName: "photo"))
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                        .opacity(opacidad)
                        .cornerRadius(12)
                }

                Text("Edad: \(Int(edad))")
                    .font(.title2)

                VStack(alignment: .leading) {
                    Text("Edad").font(.caption).foregroundColor(.secondary)
                    Slider(value: $edad, in: 0...100, step: 1)
                }
                .padding(.horizontal)

                VStack(alignment: .leading) {
                    Text("Opacidad").font(.caption).foregroundColor(.secondary)
                    Slider(value: $opacidad, in: 0...1)
                }
                .padding(.horizontal)

                HStack(spacing: 12) {
                    Button("Cambiar color") {
                        colorFondo = Color(
                            red: .random(in: 0...1),
                            green: .random(in: 0...1),
                            blue: .random(in: 0...1)
                        )
                    }
                    Button(mostrarImagen ? "Ocultar" : "Mostrar") {
                        mostrarImagen.toggle()
                    }
                    Button("Reset") {
                        edad = 0
                        opacidad = 1
                        mostrarImagen = true
                        colorFondo = .white
                    }
                }
                .buttonStyle(.borderedProminent)

                PhotosPicker("Seleccionar imagen", selection: $imagenSeleccionada, matching: .images)
                    .buttonStyle(.bordered)
            }
            .padding()
        }
        .background(colorFondo)
        .navigationTitle("Actividad 2")
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: imagenSeleccionada) {
            Task {
                if let data = try? await imagenSeleccionada?.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    imagen = Image(uiImage: uiImage)
                }
            }
        }
    }
}

 
