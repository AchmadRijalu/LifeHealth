//
//  AuthDataSourc.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 26/10/25.
//

import Foundation
import Alamofire
import Combine
import SwiftyJSON

protocol AuthRemoteDataSourceProtocol: AnyObject {
    func login(username: String, password: String) -> AnyPublisher<String, Error>
    func getToken() -> String?
    func logout()
}

final class AuthRemoteDataSource: NSObject {
    private let keychainRepository: KeychainRepositoryProtocol
    
    static func sharedInstance(_ keychainRepository: KeychainRepositoryProtocol) -> AuthRemoteDataSource {
        AuthRemoteDataSource(keychainRepository: keychainRepository)
    }
    
    private init(keychainRepository: KeychainRepositoryProtocol) {
        self.keychainRepository = keychainRepository
        super.init()
    }
}

extension AuthRemoteDataSource: AuthRemoteDataSourceProtocol {
    
    func login(username: String, password: String) -> AnyPublisher<String, Error> {
        let url = Endpoints.Gets.login.url
        let headers = APICall.headers
        let parameters = [
            "username": username,
            "password": password
        ]
        
        return Future<String, Error> { [weak self] completion in
            AF.request(url,
                       method: .post,
                       parameters: parameters,
                       encoding: JSONEncoding.default,
                       headers: headers)
            .responseData { response in
                let json = JSON(response.data ?? Data())
                if let token = json["token"].string {
                    self?.keychainRepository.saveToken(token)
                    completion(.success(token))
                }
                if let errorMessage = json["error"].string {
                    completion(.failure(AuthError.server(errorMessage)))
                    return
                }
            }
        }
        .eraseToAnyPublisher()
    }
    
    func getToken() -> String? {
        keychainRepository.getToken()
    }
    
    func logout() {
        keychainRepository.deleteToken()
    }
}


extension AuthRemoteDataSource {
    enum AuthError: LocalizedError {
        case server(String)
        
        var errorDescription: String? {
            switch self {
            case .server(let message): return message
            }
        }
    }
}

