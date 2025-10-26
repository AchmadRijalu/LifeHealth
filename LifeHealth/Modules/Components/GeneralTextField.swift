//
//  GeneralTextField.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 24/10/25.
//

import SwiftUI

struct GeneralTextField: View {
    enum Mode {
        case username
        case password
        case number
        case email
    }
    
    let mode: Mode
    let label: String
    let placeholder: String
    @Binding var text: String
    var showForgotPassword: Bool = false
    var onForgotPassword: (() -> Void)?
    
    @State private var isSecure: Bool = true
    @FocusState private var isFocused: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(label)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(hex: "1E293B"))
                
                Spacer()
                
                if showForgotPassword {
                    Button(action: {
                        onForgotPassword?()
                    }) {
                        Text("Lupa \(label) anda ?")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(hex: "597393"))
                    }
                }
            }
            
            HStack {
                if mode == .password && isSecure {
                    SecureField(placeholder, text: $text)
                        .font(.system(size: 16))
                        .focused($isFocused)
                } else {
                    TextField(placeholder, text: $text)
                        .font(.system(size: 16))
                        .keyboardType(keyboardType)
                        .textContentType(textContentType)
                        .autocorrectionDisabled(mode == .email)
                        .textInputAutocapitalization(autocapitalization)
                        .focused($isFocused)
                        .onChange(of: text) { newValue in
                            if mode == .number {
                                text = String(newValue.filter { $0.isNumber }.prefix(16))
                            }
                        }
                }
                
                if mode == .password {
                    Button(action: {
                        isSecure.toggle()
                    }) {
                        Image(systemName: isSecure ? "eye.fill" : "eye.slash.fill")
                            .foregroundColor(Color(hex: "6B7280"))
                    }
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(8)
            .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y: 8)
        }
    }
    
    private var keyboardType: UIKeyboardType {
        switch mode {
        case .email:
            return .emailAddress
        case .number:
            return .numberPad
        default:
            return .default
        }
    }
    
    private var textContentType: UITextContentType? {
        switch mode {
        case .email:
            return .emailAddress
        case .password:
            return .password
        case .username:
            return .username
        default:
            return nil
        }
    }
    
    private var autocapitalization: TextInputAutocapitalization {
        switch mode {
        case .email:
            return .never
        default:
            return .sentences
        }
    }
}
