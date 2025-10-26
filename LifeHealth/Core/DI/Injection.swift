//
//  Injection.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 26/10/25.
//

import Foundation

final class Injection: NSObject {
    
    private func provideAuthRepository() -> AuthRepositoryProtocol {
        let keychain: KeychainRepositoryProtocol = KeychainRepository()
        let remote: AuthRemoteDataSource = AuthRemoteDataSource.sharedInstance(keychain)
        
        return AuthRepository.sharedInstance(remote)
    }
    
    func provideLogin() -> LoginUseCase {
        let repository = provideAuthRepository()
        return LoginRepositoryImpl(repository: repository)
    }
}
