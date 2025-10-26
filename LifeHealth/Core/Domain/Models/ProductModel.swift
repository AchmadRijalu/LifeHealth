//
//  Untitled.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct ProductModel: Identifiable {
    let id = UUID()
    let imageName: String
    let name: String
    let price: String
    let stock: String
    let rating: Int
}
