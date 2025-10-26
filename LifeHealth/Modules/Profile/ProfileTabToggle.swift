//
//  ProfileTabToggle.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct ProfileTabToggle: View {
    @Binding var selectedTab: ProfileTab
    
    enum ProfileTab {
        case profileSaya
        case pengaturan
    }
    
    var body: some View {
        HStack(spacing: 12) {
            ServiceTypeButton(
                title: "Profile Saya",
                isSelected: selectedTab == .profileSaya,
                action: {
                    selectedTab = .profileSaya
                }
            )
            
            ServiceTypeButton(
                title: "Pengaturan",
                isSelected: selectedTab == .pengaturan,
                action: {
                    selectedTab = .pengaturan
                }
            )
        }
    }
}

#Preview {
    ProfileView()
}
