//
//  LifeHealthApp.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

enum AppPages: Hashable {
    case login
    case register
    case home
    case profile
}

enum FullScreenCover: String, Identifiable {
    case none
    var id: String {
        self.rawValue
    }
}
