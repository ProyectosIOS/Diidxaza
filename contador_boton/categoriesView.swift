//
//  categoriesView.swift
//  contador_boton
//
//  Created by Alumno on 21/04/26.
//

import SwiftUI

struct Category: Identifiable {

    let id = UUID()
    let icon: String
    let name: String
    let count: String
    let color: Color
}

let categories = [

    Category(
        icon: "🐶",
        name: "Animales",
        count: "10 palabras",
        color: Color(red: 0.22, green: 0.55, blue: 0.42)
    ),

    Category(
        icon: "🍉",
        name: "Frutas",
        count: "10 palabras",
        color: Color(red: 0.85, green: 0.25, blue: 0.35)
    ),

    Category(
        icon: "👨‍👩‍👧",
        name: "Familia",
        count: "7 palabras",
        color: Color(red: 0.95, green: 0.60, blue: 0.20)
    ),

    Category(
        icon: "🏠",
        name: "Casa",
        count: "10 palabras",
        color: Color(red: 0.72, green: 0.35, blue: 0.25)
    ),

    Category(
        icon: "🌈",
        name: "Colores",
        count: "10 palabras",
        color: Color(red: 0.45, green: 0.35, blue: 0.85)
    ),

    Category(
        icon: "🔢",
        name: "Números",
        count: "10 palabras",
        color: Color(red: 0.20, green: 0.55, blue: 0.75)
    )
]

struct CategoriesView: View {

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        ZStack {

            // Fondo artesanal
            LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.96, blue: 0.88),
                    Color(red: 0.98, green: 0.88, blue: 0.75)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 25) {

                // Encabezado
                VStack(spacing: 12) {

                    Text("🌽 Didxazá")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(
                            Color(red: 0.55, green: 0.20, blue: 0.25)
                        )

                    Text("¿Qué quieres aprender?")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(
                            Color(
                                red: 0.45,
                                green: 0.22,
                                blue: 0.20
                            )
                        )

                    Text("Escoge una categoría divertida")
                        .foregroundColor(.black)
                }
                .padding(.top, 20)

                // Grid de categorías
                LazyVGrid(columns: columns, spacing: 20) {

                    ForEach(categories) { category in

                        NavigationLink(
                            destination: WordView(
                                category: category.name
                            )
                        ) {

                            CategoryCard(category: category)
                        }
                    }
                }
                .padding(.horizontal)

                Spacer()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct CategoryCard: View {

    let category: Category

    var body: some View {

        VStack(spacing: 15) {

            ZStack {

                Circle()
                    .fill(Color.white.opacity(0.25))
                    .frame(width: 70, height: 70)

                Text(category.icon)
                    .font(.system(size: 35))
            }

            Text(category.name)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(category.count)
                .font(.caption)
                .foregroundColor(.white.opacity(0.85))
        }
        .frame(height: 190)
        .frame(maxWidth: .infinity)
        .background(

            LinearGradient(
                colors: [
                    category.color,
                    category.color.opacity(0.75)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(28)
        .shadow(
            color: category.color.opacity(0.35),
            radius: 10,
            x: 0,
            y: 6
        )
    }
}

#Preview {
    NavigationStack {
        CategoriesView()
    }
}
