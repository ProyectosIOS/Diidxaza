//
//  finalIOS.swift
//  contador_boton
//
//  Created by Alumno on 21/04/26.
//

import Foundation
import SwiftUI

@main
struct AppMain: App {

    init() {

        // Cargar datos desde CSV
        CSVLoader.loadCSV()
    }

    var body: some Scene {

        WindowGroup {
            ContentView()
        }
    }
}
