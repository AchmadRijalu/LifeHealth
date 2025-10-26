//
//  ServiceTypeButton.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct ServiceTypeToggle: View {
    @Binding var selectedType: ServiceType
    
    enum ServiceType {
        case unit
        case package
    }
    
    var body: some View {
        HStack(spacing: 12) {
            ServiceTypeButton(
                title: "Satuan",
                isSelected: selectedType == .unit,
                action: {
                    selectedType = .unit
                }
            )
            
            ServiceTypeButton(
                title: "Paket Pemeriksaan",
                isSelected: selectedType == .package,
                action: {
                    selectedType = .package
                }
            )
            
            Spacer()
        }
    }
}

struct ServiceTypeButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? .white : Color(hex: "002060"))
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(isSelected ? Color(hex: "00D9D5") : Color.white)
                .cornerRadius(20)
                .shadow(color: Color.black.opacity(0.08), radius: 4, x: 0, y: 2)
        }
    }
}
