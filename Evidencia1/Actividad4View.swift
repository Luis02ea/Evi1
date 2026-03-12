import SwiftUI

struct TareaItem: Identifiable {
    let id = UUID()
    var titulo: String
    var terminada: Bool
}

struct Actividad4View: View {
    @State private var tareas: [TareaItem] = [
        TareaItem(titulo: "Comprar víveres", terminada: false),
        TareaItem(titulo: "Aprender SwiftUI", terminada: true)
    ]
    @State private var nuevaTarea: String = ""

    var body: some View {
        VStack {
            HStack(spacing: 12) {
                TextField("¿Qué necesitas hacer hoy?", text: $nuevaTarea)
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color(.systemGray5), lineWidth: 1)
                    )

                Button(action: agregarTarea) {
                    Image(systemName: "plus")
                        .font(.title2.bold())
                        .foregroundColor(.white)
                        .frame(width: 50, height: 50)
                        .background(Color.blue)
                        .cornerRadius(12)
                        .shadow(color: .blue.opacity(0.4), radius: 5, x: 0, y: 4)
                }
            }
            .padding()

            List {
                ForEach($tareas) { $tarea in
                    HStack {
                        Text(tarea.titulo)
                            .strikethrough(tarea.terminada)
                            .foregroundColor(tarea.terminada ? .gray : .primary)
                        Spacer()
                        Image(systemName: tarea.terminada ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(tarea.terminada ? .green : .gray)
                            .font(.title2)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        withAnimation(.spring()) {
                            tarea.terminada.toggle()
                        }
                    }
                }
                .onDelete(perform: eliminarTarea)
            }
            .listStyle(.plain)
        }
        .navigationTitle("Actividad 4")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }

    private func agregarTarea() {
        guard !nuevaTarea.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        withAnimation {
            tareas.insert(TareaItem(titulo: nuevaTarea, terminada: false), at: 0)
            nuevaTarea = ""
        }
    }

    private func eliminarTarea(at offsets: IndexSet) {
        withAnimation { tareas.remove(atOffsets: offsets) }
    }
}
