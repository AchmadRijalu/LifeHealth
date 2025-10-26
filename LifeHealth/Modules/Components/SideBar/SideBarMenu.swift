//
//  SideBarMenu.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct SidebarMenu: View {
    @Binding var isShowing: Bool
    let userName: String
    let membershipType: String
    let profileImage: String
    
    var onProfileTap: (() -> Void)?
    var onSettingsTap: (() -> Void)?
    var onLogout: (() -> Void)?
    
    var body: some View {
        ZStack {
            if isShowing {
                Color(hex: "002060").opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            isShowing = false
                        }
                    }
                VStack {
                    HStack {
                        Button(action: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                isShowing = false
                            }
                        }) {
                            ZStack {
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 24, height: 24)
                                
                                Image(systemName: "xmark")
                                    .foregroundColor(Color(hex: "1E3A8A"))
                                    .font(.system(size: 12, weight: .semibold))
                            }
                        }
                        Spacer()
                    }.padding(.leading, 24)
                    Spacer()
                }
            }
            HStack(spacing: 0) {
                Spacer()
                VStack{
                    VStack {
                        HStack(spacing: 16) {
                            Image(profileImage)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 40, height: 40)
                                .clipShape(Circle())
                                .overlay(
                                    Circle()
                                        .stroke(Color.white, lineWidth: 2)
                                )
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(userName)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundStyle(Color(hex: "002060"))
                                
                                Text(membershipType)
                                    .font(.system(size: 11, weight: .semibold))
                                    .foregroundStyle(Color(hex: "002060"))
                            }
                        }
                        
                        SidebarMenuItem(
                            title: "Profile Saya",
                            action: {
                                onProfileTap?()
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    isShowing = false
                                }
                            }
                        )
                        SidebarMenuItem(
                            title: "Pengaturan",
                            action: {
                                onSettingsTap?()
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    isShowing = false
                                }
                            }
                        ).padding(.bottom, 14)
                        
                        Button(action: {
                            onLogout?()
                        }) {
                            Text("Logout")
                                .font(.system(size: 11, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 7)
                                .background(Color.red)
                                .foregroundStyle(.white)
                                .cornerRadius(25)
                        }
                        .padding(.bottom, 40)
                    }
                    .padding(EdgeInsets(top: 122, leading: 40, bottom: 0, trailing: 124))
                    
                    VStack(spacing: 16) {
                        Text("Ikuti kami di")
                            .font(.system(size: 14, weight: .medium))
                        
                        HStack(spacing: 20) {
                            SocialMediaButton(icon: "f.circle.fill") {}
                            
                            SocialMediaButton(icon: "camera.circle.fill") {}
                            
                            SocialMediaButton(icon: "bird.circle.fill") {}
                        }
                    }.padding(.top, 46).foregroundStyle(Color(hex: "002060"))
                    
                    Spacer()
                    
                    HStack(spacing: 20) {
                        Button(action: {}) {
                            Text("FAQ")
                                .font(.system(size: 12))
                        }
                        
                        Button(action: {}) {
                            Text("Terms and Conditions")
                                .font(.system(size: 12))
                        }
                    }
                    .foregroundColor(Color(hex: "BEBEBE"))
                    .padding(.horizontal, 20)
                    .padding(.bottom, 86)
                }
                .frame(width: 320)
                .foregroundStyle(.black)
                .background(.white)
                .offset(x: isShowing ? 0 : 320)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: isShowing)
    }
}
