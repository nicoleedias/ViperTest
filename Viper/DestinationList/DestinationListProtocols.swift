//
//  DestinationListProtocols.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//
import Foundation
import SwiftUI

// --- Contratos da View para o Presenter ---
// O que a View pode pedir ao Presenter
protocol DestinationListPresenterProtocol: ObservableObject {
// Variáveis que a View vai observar
var destinations: [Destination] { get set }

// Funções que a View pode chamar
func viewDidLoad()
func userDidSelectDestination(_ destination: Destination)


}

// --- Contratos do Presenter para o Interactor ---
// O que o Presenter pode pedir ao Interactor
protocol DestinationListInteractorInputProtocol {
func fetchDestinations()
}

// --- Contratos do Interactor para o Presenter ---
// O que o Interactor vai responder para o Presenter
protocol DestinationListInteractorOutputProtocol: AnyObject {
func didFetchDestinations(_ destinations: [Destination])
// futuramente: func didFailFetchingDestinations(_ error: Error)
}

// --- Contratos do Presenter para o Router ---
// O que o Presenter pode pedir ao Router
protocol DestinationListRouterProtocol {
// O Router será responsável por criar a View de Detalhe
// quando o usuário tocar em um item da lista
func createDetailView(for destination: Destination) -> AnyView
}
