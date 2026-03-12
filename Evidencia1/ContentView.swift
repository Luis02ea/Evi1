import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.blue.opacity(0.15), Color.purple.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 24) {
                    Text("🎓 Mis Actividades")
                        .font(.largeTitle.bold())
                        .padding(.bottom, 10)

                    NavigationLink(destination: Actividad1View()) {
                        MenuButton(titulo: "Actividad 1", subtitulo: "Datos personales", icono: "person.fill", color: .blue)
                    }

                    NavigationLink(destination: Actividad2View()) {
                        MenuButton(titulo: "Actividad 2", subtitulo: "Imagen y controles", icono: "photo.fill", color: .green)
                    }

                    NavigationLink(destination: Actividad4View()) {
                        MenuButton(titulo: "Actividad 4", subtitulo: "Lista de tareas", icono: "checklist", color: .orange)
                    }
                }
                .padding()
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
    }
}

struct MenuButton: View {
    let titulo: String
    let subtitulo: String
    let icono: String
    let color: Color

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icono)
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(color)
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 4) {
                Text(titulo)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(subtitulo)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}

#Preview
{
    ContentView()
}
