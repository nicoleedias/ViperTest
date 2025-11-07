//
//  DestinationListInteractor.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//

import Foundation

class DestinationListInteractor: DestinationListInteractorInputProtocol {

// O Interactor precisa de uma referência fraca ao Presenter para conseguir responder a ele.
weak var presenter: DestinationListInteractorOutputProtocol?

func fetchDestinations() {
    // --- SIMULAÇÃO DE REDE ---
    // Em uma aplicação real, aqui eu chamaria uma API, um banco de dados, etc.
    // mas estou apenas criando dados de mentira depois de 1 segundo.
    
    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
        let mockData = [
            Destination(id: UUID(), name: "Londres", description: "A terra do Big Ben e dos dias cinzentos cheios de charme.", imageName: "londres"),
            Destination(id: UUID(), name: "Shibuya", description: "O cruzamento mais famoso do mundo, onde a cidade pulsa em neon.", imageName: "shibuya"),
            Destination(id: UUID(), name: "Bangkok", description: "A cidade dos templos dourados e da energia que nunca dorme.", imageName: "bangkok")
        ]
        
        // Avisa ao Presenter que os dados chegaram
        self.presenter?.didFetchDestinations(mockData)
    }
}


}
