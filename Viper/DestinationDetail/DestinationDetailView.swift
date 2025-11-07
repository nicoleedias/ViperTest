//
//  DestinationDetailView.swift
//  Viper
//
//  Created by Nicole Dias on 06/11/25.
//


import SwiftUI

struct DestinationDetailView: View {


@StateObject var presenter: DestinationDetailPresenter


init(presenter: DestinationDetailPresenter) {
    _presenter = StateObject(wrappedValue: presenter)

}
    var destination: Destination {
        presenter.destination
    }

var body: some View {

    VStack(){
                
                Text(destination.name)
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.leading)

                Image(destination.imageName)
                    .resizable()

                    .frame(width: 380, height: 300)
                    .cornerRadius(30)
                Text(destination.description)
            
        }
    .padding(.bottom, 80)
    
    .navigationTitle("Próximo destino")
   
}


}
