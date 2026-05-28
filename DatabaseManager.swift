//
//  DatabaseManager.swift
//  contador_boton
//
//  Created by Alumno on 06/05/26.
//
import Foundation
import SQLite3

class DatabaseManager {

    static let shared = DatabaseManager()

    var db: OpaquePointer?

    init() {
        openDatabase()
        createTable()
    }

    // MARK: - Abrir base de datos
    func openDatabase() {

        let fileURL = try! FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)
            .first!
            .appendingPathComponent("ZapotecDB.sqlite")

        if sqlite3_open(fileURL.path, &db) != SQLITE_OK {
            print("Error abriendo base de datos")
        } else {
            print("Base de datos abierta")
        }
    }

    // MARK: - Crear tabla
    func createTable() {

        let query = """
        CREATE TABLE IF NOT EXISTS words (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            category TEXT,
            zapotec TEXT,
            spanish TEXT,
            image TEXT,
            audio TEXT
        );
        """

        var statement: OpaquePointer?

        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {

            if sqlite3_step(statement) == SQLITE_DONE {
                print("Tabla creada")
            }
        }

        sqlite3_finalize(statement)
    }

    // MARK: - Insertar palabras
    func insertWord(category: String,
                    zapotec: String,
                    spanish: String,
                    image: String,
                    audio: String) {

        let insertQuery = """
        INSERT INTO words (category, zapotec, spanish, image, audio)
        VALUES (?, ?, ?, ?, ?);
        """

        var statement: OpaquePointer?

        if sqlite3_prepare_v2(db, insertQuery, -1, &statement, nil) == SQLITE_OK {

            sqlite3_bind_text(statement, 1, (category as NSString).utf8String, -1, nil)
            sqlite3_bind_text(statement, 2, (zapotec as NSString).utf8String, -1, nil)
            sqlite3_bind_text(statement, 3, (spanish as NSString).utf8String, -1, nil)
            sqlite3_bind_text(statement, 4, (image as NSString).utf8String, -1, nil)
            sqlite3_bind_text(statement, 5, (audio as NSString).utf8String, -1, nil)

            if sqlite3_step(statement) == SQLITE_DONE {
                print("Palabra insertada correctamente")
            } else {
                print("Error insertando palabra")
            }
        } else {
            print("Error preparando INSERT")
        }

        sqlite3_finalize(statement)
    }

    // MARK: - Obtener palabras
    func fetchWords() -> [WordModel] {

        var words: [WordModel] = []

        let query = "SELECT * FROM words"

        var statement: OpaquePointer?

        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {

            while sqlite3_step(statement) == SQLITE_ROW {

                let category = String(cString: sqlite3_column_text(statement, 1))
                let zapotec = String(cString: sqlite3_column_text(statement, 2))
                let spanish = String(cString: sqlite3_column_text(statement, 3))
                let image = String(cString: sqlite3_column_text(statement, 4))
                let audio = String(cString: sqlite3_column_text(statement, 5))

                let word = WordModel(
                    category: category,
                    zapotec: zapotec,
                    spanish: spanish,
                    image: image,
                    audio: audio
                )

                words.append(word)
            }
        } else {
            print("Error leyendo datos")
        }

        sqlite3_finalize(statement)

        return words
    }
}
