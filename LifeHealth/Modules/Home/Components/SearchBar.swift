//
//  SearchBar.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//
import SwiftUI

struct SearchBar: View {
    @Binding var text: String
    var placeholder: String = "Search"
    var onSearch: (() -> Void)?
    
    var body: some View {
        HStack(spacing: 12) {
            Button(action: {
            }) {
                Image(systemName: "line.3.horizontal.decrease")
                    .foregroundColor(Color(hex: "1E293B"))
                    .font(.system(size: 20))
            }
            HStack(spacing: 8) {
                TextField(placeholder, text: $text)
                    .font(.system(size: 16))
                    .foregroundColor(Color(hex: "BEBEBE"))
                
                Button(action: {
                    onSearch?()
                }) {
                    Image("search-image")
                        .frame(width: 12, height: 12)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.white)
            .clipShape(.capsule)
            .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        }
    }
}
