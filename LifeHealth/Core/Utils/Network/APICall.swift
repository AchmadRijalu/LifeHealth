//
//  APICall.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import Foundation
import Alamofire

struct APICall{
    static let baseUrl = "https://reqres.in/api"
    static let baseImageUrl = ""
    static var apiKey: String {
        return "reqres-free-v1"
    }
    
    static var headers: HTTPHeaders {
        return ["x-api-key": self.apiKey]
    }
}

protocol Endpoint {
    var url: String {get}
}

enum Endpoints {
    enum Gets: Endpoint {
        case login
        
        var url: String {
            switch self {
            case .login:
                return "\(APICall.baseUrl)/login"
            }
        }
    }
}
