//
//  RegisterView.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

struct RegisterView: View {
    @State private var namaDepan = ""
    @State private var namaBelakang = ""
    @State private var noKTP = ""
    @State private var email = ""
    @State private var noTelpon = ""
    @State private var password = ""
    @State private var konfirmasiPassword = ""
    @EnvironmentObject private var coordinator: Coordinator
    
    var body: some View {
        ScrollView {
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
                .padding(.bottom, 24)
                Image("login-image")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    .padding(.bottom, 24)
                HStack(spacing: 12) {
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
                }
                .padding(.bottom, 24)
                GeneralTextField(
                    mode: .number,
                    label: "No. KTP",
                    placeholder: "Masukkan No. KTP anda",
                    text: $noKTP
                )
                .padding(.bottom, 24)
                        
                GeneralTextField(
                    mode: .email,
                    label: "Email",
                    placeholder: "Masukkan email anda",
                    text: $email
                )
                .padding(.bottom, 24)
                
               
                GeneralTextField(
                    mode: .username,
                    label: "No. Telpon",
                    placeholder: "Masukkan no telepon anda",
                    text: $noTelpon
                )
                .padding(.bottom, 24)
                
                GeneralTextField(
                    mode: .password,
                    label: "Password",
                    placeholder: "Masukkan password anda",
                    text: $password
                )
                .padding(.bottom, 24)
                
         
                GeneralTextField(
                    mode: .password,
                    label: "Konfirmasi Password",
                    placeholder: "Konfirmasi password anda",
                    text: $konfirmasiPassword
                )
                .padding(.bottom, 32)
                GeneralButton(
                    title: "Register",
                    color: Color(hex: "1E3A8A"),
                    trailingIcon: Image(systemName: "arrow.right"),
                    action: {}
                )
                .padding(.bottom, 24)
                HStack {
                    Spacer()
                    Text("Sudah punya akun ?")
                        .font(.system(size: 14))
                        .foregroundColor(Color(hex: "9CA3AF"))
                    Button(action: {
                        coordinator.pop()
                    }) {
                        Text("Login sekarang")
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
                .padding(.bottom, 40)
            }
            .padding(.horizontal, 24)
            .padding(.top, 110)
        }
        .background(
            LinearGradient(
                colors: [Color(hex: "EFF6FF"), Color.white],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}

#Preview {
    RegisterView()
        .environmentObject(Coordinator(injection: Injection()))
}
