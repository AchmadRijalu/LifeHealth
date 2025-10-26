//
//  LifeHealthApp.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

class Coordinator: ObservableObject {
    @Published var path: NavigationPath = NavigationPath()
    @Published var fullScreenCover: FullScreenCover?
    let injection: Injection
    
    init(injection: Injection) {
        self.injection = injection
    }
    
    func push(page: AppPages) {
        path.append(page)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
    
    func presentFullScreenCover(_ cover: FullScreenCover) {
        self.fullScreenCover = cover
    }
    
    func dismissCover() {
        self.fullScreenCover = nil
    }
    
    @ViewBuilder
    func build(page: AppPages) -> some View {
        switch page {
        case .login:
            let loginViewModel = LoginViewModel(loginUseCase: injection.provideLogin())
            LoginView(viewModel: loginViewModel)
        case .register:
            RegisterView()
        case .home:
            HomeView()
        case .profile:
            ProfileView()
        }
    }
    
    @ViewBuilder
    func buildCover(cover: FullScreenCover) -> some View {
        switch cover {
        case .none:
            EmptyView()
        }
    }
}
