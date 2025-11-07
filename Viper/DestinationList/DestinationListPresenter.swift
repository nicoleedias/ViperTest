//
//  DestinationListPresenter.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//
import Foundation
import Combine

// Nesse caso, o Presenter é um ObservableObject
class DestinationListPresenter: DestinationListPresenterProtocol, DestinationListInteractorOutputProtocol {

// A View vai observar esta variável
@Published var destinations: [Destination] = []

// Referências para o Interactor e Router
private var interactor: DestinationListInteractorInputProtocol
let router: DestinationListRouterProtocol

// O Presenter é inicializado com suas dependências
init(interactor: DestinationListInteractorInputProtocol, router: DestinationListRouterProtocol) {
    self.interactor = interactor
    self.router = router
}

// --- Implementação do ViewToPresenterProtocol ---

func viewDidLoad() {
    // A View avisou que carregou, então pedimos os dados ao Interactor
    interactor.fetchDestinations()
}

func userDidSelectDestination(_ destination: Destination) {
    // A View avisou que o usuário tocou em um destino.
    // O Presenter não sabe como navegar. Ele pede ao Router.
    // Mas o Router só precisa *construir* a view. A navegação
    // será controlada pela View (SwiftUI).
    
    // Esta função não fará nada por enquanto.
    // A navegação será feita na View com o Router.
    print("Usuário selecionou \(destination.name)")
}

// --- Implementação do InteractorToPresenterProtocol ---

func didFetchDestinations(_ destinations: [Destination]) {
    // O Interactor nos devolveu os dados.
    // Atualizamos nossa variável @Published, e a View (SwiftUI)
    // vai reagir a essa mudança automaticamente!
    self.destinations = destinations
}


}
