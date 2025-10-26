//
//  GeneralButton.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

struct GeneralButton: View {
    let title: String
    let color: Color
    let action: () -> Void
    let trailingIcon: Image?
    
    init(
        title: String,
        color: Color = .blue,
        trailingIcon: Image? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.color = color
        self.trailingIcon = trailingIcon
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Text(title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                HStack {
                    Spacer()
                    if let icon = trailingIcon {
                        icon
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                            .foregroundColor(.white)
                            .padding(.trailing, 20)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(color)
            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 3).cornerRadius(8)
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    VStack(spacing: 20) {
        GeneralButton(title: "Login", color: .blue, trailingIcon: Image(systemName: "arrow.right")) {
            print("Login tapped")
        }
        GeneralButton(title: "Register", color: .green) {
            print("Register tapped")
        }
    }
    .padding()
}

