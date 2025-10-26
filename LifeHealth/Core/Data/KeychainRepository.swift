//
//  KeychainRepository.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 26/10/25.
//

import Foundation
import KeychainSwift

protocol KeychainRepositoryProtocol {
    func saveToken(_ token: String)
    func getToken() -> String?
    func deleteToken()
}

final class KeychainRepository: KeychainRepositoryProtocol {
    private let keychain = KeychainSwift()
    private let tokenKey = "userToken"

    func saveToken(_ token: String) {
        keychain.set(token, forKey: tokenKey)
    }

    func getToken() -> String? {
        keychain.get(tokenKey)
    }

    func deleteToken() {
        keychain.delete(tokenKey)
    }
}
