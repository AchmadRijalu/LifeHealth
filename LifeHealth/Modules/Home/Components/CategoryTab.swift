//
//  CategoryTab.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct CategoryTab: View {
    let title: String
    let isSelected: Bool
    
    var body: some View {
        Text(title)
            .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
            .foregroundColor(isSelected ? .white : Color(hex: "64748B"))
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(isSelected ? Color(hex: "1E3A8A") : Color.white)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}
