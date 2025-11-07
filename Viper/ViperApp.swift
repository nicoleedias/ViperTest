//
//  ViperApp.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//

import SwiftUI

@main
struct DestinosApp: App {
var body: some Scene {
WindowGroup {
// Em vez de 'ContentView()'
// Nós pedimos ao nosso Router para construir o primeiro módulo.
DestinationListRouter.createModule()
}
}
}
