//
//  DestinationDetailPresenter.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//


import Foundation
import Combine

// Nesse caso, o Presenter é um ObservableObject
class DestinationDetailPresenter: DestinationDetailPresenterProtocol, DestinationDetailInteractorOutputProtocol{
    
    // A View vai observar esta variável
    @Published var destination: Destination
    
    // Referência para o Interactor 
    private var interactor: DestinationDetailInteractorInputProtocol
    
    // O Presenter é inicializado com suas dependências
    init(interactor: DestinationDetailInteractorInputProtocol, destination: Destination) {
        self.interactor = interactor
        self.destination = destination
    }
    
    
    
}
