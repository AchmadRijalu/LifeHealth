//
//  ProfileView.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct ProfileView: View {
    @State private var selectedTab: ProfileTabToggle.ProfileTab = .profileSaya
    @State private var namaDepan = ""
    @State private var namaBelakang = ""
    @State private var email = ""
    @State private var noTelpon = ""
    @State private var noKTP = ""
    @State private var showSidebar = false
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                GeneralToolBar(leadingButtonAction: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        showSidebar.toggle()
                    }
                })
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .center, spacing: 0) {
                        HStack {
                         Spacer()
                        ProfileTabToggle(selectedTab: $selectedTab)
                                .padding(.top, 24)
                                .padding(.bottom, 20)
                        Spacer()
                        }
                        VStack {
                            ProfileHeaderCard(
                                name: "Angga Praja",
                                membershipType: "Membership BBLK",
                                profileImage: "profile-image"
                            )
                            .padding(.bottom, 24)
                            VStack {
                                Text("Pilih data yang ingin ditampilkan")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color(hex: "002060"))
                                    .padding(.bottom, 16)
                                
                                
                                DataSelectionCard(
                                    icon: "profile-icon-image",
                                    title: "Data Diri",
                                    subtitle: "Data diri anda sesuai KTP",
                                    iconColor: Color(hex: "00D9D5"),
                                    onTap: {}
                                )
                                .padding(.bottom, 24)
                                VStack(spacing: 20) {
                                    GeneralTextField(
                                        mode: .username,
                                        label: "Nama Depan",
                                        placeholder: "Jhon",
                                        text: $namaDepan
                                    )
                                    
                                    GeneralTextField(
                                        mode: .username,
                                        label: "Nama Belakang",
                                        placeholder: "Doe",
                                        text: $namaBelakang
                                    )
                                    GeneralTextField(
                                        mode: .email,
                                        label: "Email",
                                        placeholder: "Masukkan email anda",
                                        text: $email
                                    )
                                    GeneralTextField(
                                        mode: .username,
                                        label: "No Telpon",
                                        placeholder: "Masukkan no telpon anda",
                                        text: $noTelpon
                                    )
                                    GeneralTextField(
                                        mode: .number,
                                        label: "No. KTP",
                                        placeholder: "Masukkan no KTP anda",
                                        text: $noKTP
                                    )
                                    InfoBanner(message: "Pastikan profile anda terisi dengan benar, data pribadi anda terjamin keamanannya")
                                    GeneralButton(
                                        title: "Simpan Profile",
                                        color: Color(hex: "1E3A8A"),
                                        trailingIcon: Image("profile-save-image"),
                                        action: {
                                            print("Save profile tapped")
                                        }
                                    )
                                    .padding(.top, 8).padding(.bottom, 31)
                                }
                            }.padding(.horizontal, 30)
                        }.background(.white).cornerRadius(16)
                    }
                }
                .padding(.horizontal, 32)
            }
            .background(Color(hex: "F5F8FA"))
            
            .disabled(showSidebar)
            
            SidebarMenu(
                isShowing: $showSidebar,
                userName: "Angga Praja",
                membershipType: "Membership BBLK",
                profileImage: "profile-image",
                onProfileTap: {
                },
                onSettingsTap: {
                    print("Settings tapped")
                },
                onLogout: {
                    print("Logout tapped")
                }
            )
        }
    }
}

struct ProfileHeaderCard: View {
    let name: String
    let membershipType: String
    let profileImage: String
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            Color(hex: "002060")
            GeometryReader { geometry in
                Image("profile-header-card-image")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
            }
            .ignoresSafeArea()
            VStack(spacing: 0) {
                HStack(spacing: 16) {
                    Image(profileImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 60, height: 60)
                        .clipShape(Circle())
                        .overlay(
                            Circle().stroke(Color.white, lineWidth: 3)
                        )
                    VStack(alignment: .leading, spacing: 4) {
                        Text(name)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text(membershipType)
                            .font(.system(size: 14))
                            .foregroundColor(Color.white.opacity(0.8))
                    }
                    Spacer()
                }
                .padding(.top, 37)
                .padding(.horizontal, 16)
                Spacer()
                Text("Lengkapi profile anda untuk memaksimalkan penggunaan aplikasi")
                    .font(.system(size: 13))
                    .foregroundColor(Color.white.opacity(0.9))
                    .lineLimit(2)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                    .padding(.leading, 16)
                    .background(Color(hex: "1A3E78"))
                    .clipShape(
                            RoundedCorner(radius: 20, corners: [.topLeft])
                        )
                    .frame(height: 48)
            }
        }
        .frame(height: 180)
    }
}

struct DataSelectionCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let iconColor: Color
    var onTap: (() -> Void)?
    
    var body: some View {
        Button(action: {
            onTap?()
        }) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(iconColor)
                        .frame(width: 48, height: 48)
                    
                    Image(icon)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(hex: "1E293B"))
                    
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(Color(hex: "64748B"))
                }
                Spacer()
                Image("profile-map-image")
                    .font(.system(size: 24))
                    .foregroundColor(Color(hex: "EBEDF7"))
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct InfoBanner: View {
    let message: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "info.circle.fill")
                .font(.system(size: 20))
                .foregroundColor(Color(hex: "3B82F6"))
            
            Text(message)
                .font(.system(size: 12))
                .foregroundColor(Color(hex: "64748B"))
                .lineLimit(3)
        
            Spacer()
        }
    }
}

#Preview {
    ProfileView()
}
