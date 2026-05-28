//
//  WordView.swift
//  contador_boton
//
//  Created by Alumno on 28/04/26.
//
import SwiftUI
import AVFoundation

struct WordView: View {

    let category: String

    @Environment(\.dismiss) var dismiss

    @State private var currentIndex = 0
    @State private var animateImage = false

    // Siri
    let synthesizer = AVSpeechSynthesizer()

    // Palabras filtradas
    var words: [WordModel] {

        DatabaseManager.shared
            .fetchWords()
            .filter {
                $0.category.lowercased()
                    == category.lowercased()
            }
    }

    // Función para hablar
    func speak(_ text: String) {

        let utterance = AVSpeechUtterance(string: text)

        // Español México
        utterance.voice = AVSpeechSynthesisVoice(language: "es-MX")

        // Velocidad
        utterance.rate = 0.4

        // Siri habla
        synthesizer.speak(utterance)
    }

    var body: some View {

        // Evitar crash si no hay palabras
        if words.isEmpty {

            VStack {

                Text("No hay palabras en esta categoría")
                    .font(.title2)

                Button("Volver") {
                    dismiss()
                }
                .padding()
            }

        } else {

            // Índice seguro
            let safeIndex = min(currentIndex, words.count - 1)

            // Palabra actual
            let word = words[safeIndex]

            ZStack {

                // Fondo
                LinearGradient(
                    colors: [
                        Color(red: 1.0, green: 0.96, blue: 0.88),
                        Color(red: 0.98, green: 0.90, blue: 0.75)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 25) {

                    // Barra superior
                    HStack {

                        Button {
                            dismiss()
                        } label: {

                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                                .padding()
                                .background(
                                    Circle()
                                        .fill(
                                            Color(
                                                red: 0.85,
                                                green: 0.25,
                                                blue: 0.35
                                            )
                                        )
                                )
                        }

                        Spacer()

                        Text(category)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(
                                Color(
                                    red: 0.55,
                                    green: 0.20,
                                    blue: 0.25
                                )
                            )

                        Spacer()

                        Circle()
                            .fill(Color.clear)
                            .frame(width: 45)
                    }
                    .padding(.horizontal)

                    Spacer()

                    // Tarjeta principal
                    VStack(spacing: 25) {

                        // Imagen
                        ZStack {

                            RoundedRectangle(cornerRadius: 35)
                                .fill(Color.white.opacity(0.65))
                                .frame(width: 300, height: 300)
                                .shadow(
                                    color: .black.opacity(0.08),
                                    radius: 10
                                )

                            Image(systemName: "sparkles")
                                .font(.system(size: 250))
                                .foregroundColor(.white.opacity(0.05))
                                .offset(x: 140, y: -250)

                            Image(systemName: "seal.fill")
                                .font(.system(size: 180))
                                .foregroundColor(.orange.opacity(0.08))
                                .offset(x: -120, y: 300)

                            Image(word.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 220, height: 220)
                                .scaleEffect(animateImage ? 1.05 : 0.95)
                                .animation(
                                    .easeInOut(duration: 1.8)
                                        .repeatForever(autoreverses: true),
                                    value: animateImage
                                )
                                .onAppear {

                                    animateImage = true

                                }
                        }

                        // Textos
                        VStack(spacing: 12) {

                            // Zapoteco
                            Text(word.zapotec)
                                .font(.system(size: 34, weight: .bold))
                                .foregroundColor(
                                    Color(
                                        red: 0.55,
                                        green: 0.20,
                                        blue: 0.25
                                    )
                                )

                            // Español
                            Text(word.spanish)
                                .font(.title2)
                                .foregroundColor(.gray)

                            // Botón hablar
                            Button {

                                speak(word.zapotec)

                            } label: {

                                HStack {

                                    Image(systemName: "speaker.wave.2.fill")

                                    Text("Escuchar")
                                        .fontWeight(.bold)
                                }
                                .foregroundColor(.white)
                                .padding(.horizontal, 25)
                                .padding(.vertical, 12)
                                .background(Color.orange)
                                .cornerRadius(18)
                            }

                            // Contador
                            Text("Palabra \(currentIndex + 1) de \(words.count)")
                                .font(.subheadline)
                                .foregroundColor(.gray.opacity(0.7))
                                .padding(.top, 5)
                        }
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                        // Indicadores
                        HStack(spacing: 8) {

                            ForEach(0..<words.count, id: \.self) { index in

                                Circle()
                                    .fill(
                                        index == currentIndex
                                        ? Color.orange
                                        : Color.gray.opacity(0.3)
                                    )
                                    .frame(width: 10, height: 10)
                            }
                        }
                    }

                    Spacer()

                    // Botones
                    HStack(spacing: 20) {

                        // Siguiente
                        Button {

                            if currentIndex < words.count - 1 {

                                withAnimation(.spring()) {

                                    currentIndex += 1
                                }

                            }

                        } label: {

                            HStack {

                                Image(systemName: "arrow.right.circle.fill")

                                Text("Siguiente")
                                    .fontWeight(.bold)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 60)
                            .background(

                                LinearGradient(
                                    colors: [
                                        Color(
                                            red: 0.20,
                                            green: 0.60,
                                            blue: 0.45
                                        ),
                                        Color(
                                            red: 0.15,
                                            green: 0.50,
                                            blue: 0.38
                                        )
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(22)
                            .shadow(
                                color: .green.opacity(0.3),
                                radius: 8
                            )
                        }

                        // Terminar
                        Button {

                            UIImpactFeedbackGenerator(style: .medium)
                                .impactOccurred()

                            dismiss()

                        } label: {

                            HStack {

                                Image(systemName: "xmark.circle.fill")

                                Text("Terminar")
                                    .fontWeight(.bold)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 60)
                            .background(

                                LinearGradient(
                                    colors: [
                                        Color(
                                            red: 0.85,
                                            green: 0.25,
                                            blue: 0.35
                                        ),
                                        Color(
                                            red: 0.75,
                                            green: 0.18,
                                            blue: 0.28
                                        )
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(22)
                            .shadow(
                                color: .red.opacity(0.3),
                                radius: 8
                            )
                        }
                    }
                    .padding(.horizontal)

                    Spacer()
                        .frame(height: 20)
                }
            }
            .navigationBarBackButtonHidden(true)
        }
    }
}

#Preview {

    NavigationStack {
        WordView(category: "Animales")
    }
}
