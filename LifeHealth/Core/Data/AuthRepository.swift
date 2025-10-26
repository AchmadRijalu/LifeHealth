//
//  AuthRepository.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 26/10/25.
//

import Combine

protocol AuthRepositoryProtocol {
    func login(username: String, password: String) -> AnyPublisher<String, Error>
    func getToken() -> String?
    func logout()
}

final class AuthRepository: AuthRepositoryProtocol {
    
    typealias AuthInstance = (AuthRemoteDataSource) -> AuthRepository
    
    private let remote: AuthRemoteDataSource
    
    private init(remote: AuthRemoteDataSource) {
        self.remote = remote
    }
    
    static let sharedInstance: AuthInstance = { remote in
        return AuthRepository(remote: remote)
    }
    
    func login(username: String, password: String) -> AnyPublisher<String, Error> {
        remote.login(username: username, password: password)
    }
    
    func getToken() -> String? {
        remote.getToken()
    }
    
    func logout() {
        remote.logout()
    }
}
