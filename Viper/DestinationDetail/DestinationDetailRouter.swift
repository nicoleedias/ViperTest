//
//  DestinationDetailRouter.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//
import SwiftUI


class DestinationDetailRouter {

    // Esta é a única função que ele precisa.
    // Ele constrói o módulo de detalhe e o entrega.
    static func createModule(with destination: Destination) -> some View {
        
        // criar o Interactor
        let interactor = DestinationDetailInteractor()
        
        // criar o Presenter.
        let presenter = DestinationDetailPresenter(
            interactor: interactor,
            destination: destination
        )

        interactor.presenter = presenter
        
        // criar a View com o Presenter
        let view = DestinationDetailView(presenter: presenter)
        
        // retornar a View pronta
        return view
    }
}
