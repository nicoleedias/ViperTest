//
//  DestinationListRouter.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//

import Foundation
import SwiftUI

class DestinationListRouter: DestinationListRouterProtocol {

// 1. Função Estática para criar o módulo
static func createModule() -> some View {
    // Criando as instâncias
    let router = DestinationListRouter()
    let interactor = DestinationListInteractor()
    
    // O Presenter precisa do Interactor e do Router
    let presenter = DestinationListPresenter(interactor: interactor, router: router)
    
    // O Interactor precisa do Presenter (para responder)
    interactor.presenter = presenter
    
    // A View precisa do Presenter
    let view = DestinationListView(presenter: presenter, router: router)
    
    // Retornamos a View, pronta para ser usada
    // Envolvemos em um NavigationStack para permitir a navegação
    return NavigationStack {
        view
    }
}

// 2. Função para criar o próximo módulo (Detalhe)
func createDetailView(for destination: Destination) -> AnyView {
    // Quando formos criar o módulo de Detalhe, faremos isso aqui:
    // return DestinationDetailRouter.createModule(with: destination)
    
    // Por enquanto, só uma View de placeholder:
    return AnyView(DestinationDetailRouter.createModule(with: destination))
}


}
