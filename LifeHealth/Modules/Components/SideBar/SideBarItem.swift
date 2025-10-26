//
//  SideBarItem.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct SidebarMenuItem: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .font(.system(size: 12, weight: .semibold))
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 12))
        }
        .foregroundStyle(Color(hex: "9A9A9A"))
        .padding(.vertical, 16)
        .onTapGesture {
            action()
        }
    }
}

struct SocialMediaButton: View {
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(.white)
        }
    }
}
