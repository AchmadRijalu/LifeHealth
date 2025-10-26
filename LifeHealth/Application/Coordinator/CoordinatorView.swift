//
//  LifeHealthApp.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

struct CoordinatorView: View {
    let injection: Injection
    @EnvironmentObject private var coordinator: Coordinator
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.build(page: .login)
                .navigationDestination(for: AppPages.self) { page in
                    coordinator.build(page: page).navigationBarBackButtonHidden()
                }.navigationBarBackButtonHidden()
                .fullScreenCover(item: $coordinator.fullScreenCover) { item in
                    //MARK: BottomsheetScreenCover
//                    coordinator.buildCover(cover: item)
                }
        }
    }
}
