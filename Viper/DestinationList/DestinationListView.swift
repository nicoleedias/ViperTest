//
//  DestinationListView.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//

import SwiftUI

struct DestinationListView: View {

// 1. A View "possui" o Presenter como um @StateObject
// (ou @ObservedObject se ele for injetado)
// Usaremos @StateObject aqui para simplificar.
@StateObject var presenter: DestinationListPresenter

// O Router é necessário para construir a próxima tela
private let router: DestinationListRouterProtocol

// O Presenter e o Router são injetados
init(presenter: DestinationListPresenter, router: DestinationListRouterProtocol) {
    _presenter = StateObject(wrappedValue: presenter)
    self.router = router
}

var body: some View {
    List {
        // 2. A View lê os dados direto do Presenter
        ForEach(presenter.destinations) { destination in
            
            // 3. A navegação usa o Router para construir a próxima tela
            NavigationLink {
                // O Router constrói a tela de destino
                // (Esta é a nossa adaptação SwiftUI!)
                router.createDetailView(for: destination)
            } label: {
                Text(destination.name)
            }
        }
    }
    .navigationTitle("Destinos")
    .onAppear {
        // 4. A View avisa o Presenter de eventos
        presenter.viewDidLoad()
    }
}


}
