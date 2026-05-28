//
//  CSVLoader.swift
//  contador_boton
//
//  Created by Alumno on 20/05/26.
//

import Foundation

class CSVLoader {

    static func loadCSV() {

        let existingWords = DatabaseManager.shared.fetchWords()

        // Evitar duplicados
        if !existingWords.isEmpty {

            print("La base de datos ya tiene datos")
            return
        }

        guard let path = Bundle.main.path(forResource: "words", ofType: "csv") else {

            print("CSV no encontrado")
            return
        }

        do {

            let data = try String(contentsOfFile: path, encoding: .utf8)

            let rows = data.components(separatedBy: "\n")

            for row in rows.dropFirst() {

                // Ignorar líneas vacías
                if row.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    continue
                }

                let columns = row
                    .split(separator: ",", omittingEmptySubsequences: false)
                    .map {
                        String($0).trimmingCharacters(in: .whitespacesAndNewlines)
                    }

                // Validar columnas
                guard columns.count >= 5 else {

                    print("Fila inválida: \(row)")
                    continue
                }

                let category = columns[0]
                let zapotec = columns[1]
                let spanish = columns[2]
                let image = columns[3]
                let audio = columns[4]

                DatabaseManager.shared.insertWord(
                    category: category,
                    zapotec: zapotec,
                    spanish: spanish,
                    image: image,
                    audio: audio
                )
            }

            print("CSV cargado correctamente")

        } catch {

            print("Error leyendo CSV: \(error)")
        }
    }
}
