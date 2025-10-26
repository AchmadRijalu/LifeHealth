//
//  ServiceModel.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct ServiceModel: Identifiable {
    let id = UUID()
    let title: String
    let price: String
    let location: String
    let address: String
    let imageName: String
}
