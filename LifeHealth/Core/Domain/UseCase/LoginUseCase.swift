//
//  LoginUseCase.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 26/10/25.
//

import Combine

protocol LoginUseCase {
    func fetchLogin(username: String, password: String) -> AnyPublisher<String, Error>
    func getToken() -> String?
    func logout()
}


final class LoginRepositoryImpl: LoginUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchLogin(username: String, password: String) -> AnyPublisher<String, Error> {
        return repository.login(username: username, password: password)
    }
    
    func getToken() -> String? {
        return repository.getToken()
    }
    
    func logout() {
        repository.logout()
    }
}
