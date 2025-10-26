//
//  LoginView.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

struct LoginView: View {
    @StateObject var viewModel: LoginViewModel
    @EnvironmentObject private var coordinator: Coordinator
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 4) {
                        Text("Hai, ")
                            .foregroundColor(Color(hex: "1E293B"))
                        Text("Selamat Datang")
                            .foregroundColor(Color(hex: "1E3A8A"))
                    }.font(.system(size: 28, weight: .bold))
                    Text("Silahkan login untuk melanjutkan")
                        .font(.system(size: 12))
                        .foregroundColor(Color(hex: "64748B"))
                }
                
                Image("login-image")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    .padding(.bottom, 12)
                
                GeneralTextField(
                    mode: .email,
                    label: "Email",
                    placeholder: "Masukkan email anda",
                    text: $viewModel.username
                )
                .padding(.bottom, 36)
                
                GeneralTextField(
                    mode: .password,
                    label: "Password",
                    placeholder: "Masukkan password anda",
                    text: $viewModel.password,
                    showForgotPassword: true,
                    onForgotPassword: {}
                )
                .padding(.bottom, 32)
                
                GeneralButton(
                    title: "Login",
                    color: Color(hex: "1E3A8A"),
                    trailingIcon: Image(systemName: "arrow.right"),
                    action: {
                        viewModel.login()
                    }
                )
                .disabled(viewModel.isLoading)
                .opacity(viewModel.isLoading ? 0.6 : 1.0)
                .padding(.bottom, 24)
                
                HStack {
                    Spacer()
                    Text("Belum punya akun ?")
                        .font(.system(size: 14))
                        .foregroundColor(Color(hex: "9CA3AF"))
                    Button(action: {
                        coordinator.push(page: .register)
                    }) {
                        Text("Daftar sekarang")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(Color(hex: "1E3A8A"))
                    }
                    Spacer()
                }
                .padding(.bottom, 32)
                
                HStack {
                    Spacer()
                    HStack(spacing: 4) {
                        Image(systemName: "c.circle")
                            .font(.system(size: 12))
                        Text("SILK. all right reserved.")
                            .font(.system(size: 12))
                    }
                    .foregroundColor(Color(hex: "9CA3AF"))
                    Spacer()
                }
                
                Spacer()
            }
            .padding(.top, 110)
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
            
            if viewModel.isLoading {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                ProgressView()
                    .scaleEffect(1.5)
                    .tint(.white)
            }
        }
        .background(.white)
        .onChange(of: viewModel.isLoggedIn) { isLoggedIn in
            if isLoggedIn {
                coordinator.push(page: .home)
            }
        }
    }
}
