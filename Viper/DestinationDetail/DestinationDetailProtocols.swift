//
//  DestinationDetailProtocols.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//

import Foundation
import SwiftUI

//o que a view pode pedir ao presenter
protocol DestinationDetailPresenterProtocol: ObservableObject {
    var destination: Destination { get }
}

//o que o presenter pode pedir ao interactor

protocol DestinationDetailInteractorInputProtocol {

}

//o que o Interactor vai responder para o presenter

protocol DestinationDetailInteractorOutputProtocol: AnyObject {
}

