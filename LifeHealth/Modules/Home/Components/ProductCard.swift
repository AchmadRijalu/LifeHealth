//
//  ProductCard.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct ProductCard: View {
    let imageName: String
    let name: String
    let price: String
    let stock: String
    let rating: Int
    var onTap: (() -> Void)?
    
    var body: some View {
        Button(action: {
            onTap?()
        }) {
            VStack(alignment: .center, spacing: 8) {
                HStack {
                    Spacer()
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.system(size: 16))
                        Text("\(rating)")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color(hex: "BEBEBE"))
                    }
                }
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                HStack {
                    Text(name)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(hex: "002060"))
                        .lineLimit(2)
                    Spacer()
                }
                HStack {
                    Text(price)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(Color(hex: "FF7200"))
                    Spacer()
                    Text(stock)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(Color(hex: "007025"))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color(hex: "B3FFCB"))
                        .cornerRadius(4)
                }.padding(.bottom, 22)
            }
            .frame(minWidth: 160)
            .padding(10)
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
