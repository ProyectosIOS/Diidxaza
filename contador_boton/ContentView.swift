import SwiftUI

struct ContentView: View {

    var body: some View {

        NavigationStack {

            ZStack {

                // Fondo artesanal claro
                Color(
                    red: 0.96,
                    green: 0.92,
                    blue: 0.84
                )
                .ignoresSafeArea()

                VStack(spacing: 35) {

                    Spacer()

                    // Logo principal
                    ZStack {

                        RoundedRectangle(cornerRadius: 35)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.orange.opacity(0.85),
                                        Color.pink.opacity(0.75)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 180, height: 180)

                        // Imagen del elote
                        Image("maiz")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 110, height: 110)
                    }
                    .shadow(
                        color: .orange.opacity(0.25),
                        radius: 15
                    )

                    // Textos
                    VStack(spacing: 12) {

                        Text("Diidxazá")
                            .font(.system(size: 38, weight: .bold))
                            .foregroundColor(
                                Color(
                                    red: 0.45,
                                    green: 0.22,
                                    blue: 0.20
                                )
                            )

                        Text("Aprende tu lengua materna")
                            .font(.system(size: 24, weight: .semibold))
                            .multilineTextAlignment(.center)
                            .foregroundColor(
                                Color(
                                    red: 0.45,
                                    green: 0.22,
                                    blue: 0.20
                                )
                            )

                        Text("Explora palabras, imágenes y pronunciación")
                            .font(.system(size: 18))
                            .multilineTextAlignment(.center)
                            .foregroundColor(
                                Color(
                                    red: 0.55,
                                    green: 0.38,
                                    blue: 0.30
                                )
                            )
                            .padding(.horizontal, 40)                    }

                    // Botón principal
                    NavigationLink(destination: CategoriesView()) {

                        HStack(spacing: 10) {

                            Image(systemName: "play.fill")

                            Text("Comenzar")
                                .fontWeight(.bold)
                        }
                        .foregroundColor(.white)
                        .frame(width: 260, height: 60)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color.orange,
                                    Color.pink
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(22)
                        .shadow(
                            color: .orange.opacity(0.25),
                            radius: 10
                        )
                    }

                    Spacer()

                    // Decoración inferior
                    HStack(spacing: 15) {

                        Circle()
                            .fill(Color.orange)
                            .frame(width: 15)

                        Circle()
                            .fill(Color.pink)
                            .frame(width: 15)

                        Circle()
                            .fill(Color.blue.opacity(0.8))
                            .frame(width: 15)
                    }
                    .padding(.bottom, 30)
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
