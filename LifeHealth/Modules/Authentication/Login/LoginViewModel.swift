//
//  LoginViewModel.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import Foundation
import Combine
import UIKit

final class LoginViewModel: NSObject, ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var isLoggedIn: Bool = false
    @Published var isError: Bool = false

    private let loginUseCase: LoginUseCase
    private var cancellables = Set<AnyCancellable>()
    
    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
        super.init()
    }
    
    func login() {
        guard !username.isEmpty, !password.isEmpty else {
            errorMessage = "Email dan password harus diisi"
            return
        }
        
        isLoading = true
        errorMessage = nil

        loginUseCase
            .fetchLogin(username: username, password: password)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                guard let self = self else { return }
                self.isLoading = false
                switch completion {
                case .finished:
                    break
                case .failure(let error):
                    self.presentGeneralError(errorMessage: error.localizedDescription)
                }
            } receiveValue: { [weak self] token in
                guard let self = self else { return }
                self.isLoggedIn = true
            }
            .store(in: &cancellables)
    }
    
    func getSavedToken() -> String? {
        loginUseCase.getToken()
    }
    
    func logout() {
        loginUseCase.logout()
        isLoggedIn = false
    }
    
    func presentGeneralError(errorMessage: String) {
        let bottomSheetTransitionDelegate = BottomSheetTransitionDelegate()
        let sheetVC = APIErrorBottomSheet(
            image: UIImage(systemName: "exclamationmark.triangle"),
            title: "Error",
            message: errorMessage
        )
        sheetVC.modalPresentationStyle = .custom
        sheetVC.transitioningDelegate = bottomSheetTransitionDelegate
        
        sheetVC.presentationController?.delegate = self
        
        if let topVC = UIApplication.shared.topViewController(),
           topVC.presentedViewController == nil {
            topVC.present(sheetVC, animated: true)
        }
    }
}

extension LoginViewModel: UIAdaptivePresentationControllerDelegate {
    func presentationControllerDidDismiss(_ presentationController: UIPresentationController) {
        isError = false
    }
}
