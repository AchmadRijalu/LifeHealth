//
//  GeneralToolbar.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

struct GeneralToolBar: View {
    var leadingButtonAction: () -> Void
    var trailingButtonAction: () -> Void = {}
    var secondaryTrailingButtonAction: () -> Void = {}

    var body: some View {
        HStack {
            Button {
                leadingButtonAction()
            } label: {
                Image("hamburger-image")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
            }
            Spacer()
            HStack(spacing: 32) {
                Button {
                    trailingButtonAction()
                } label: {
                    Image("shopping-cart-image")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 22, height: 22)
                }
                Button {
                    secondaryTrailingButtonAction()
                } label: {
                    Image("notification-bell-image")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 22, height: 22)
                }
            }
        }
        .padding(.horizontal, 25)
        .frame(maxWidth: .infinity, maxHeight: 55)
        .background(.clear)
    }
}


#Preview {
    GeneralToolBar(leadingButtonAction: {
        
    })
}
