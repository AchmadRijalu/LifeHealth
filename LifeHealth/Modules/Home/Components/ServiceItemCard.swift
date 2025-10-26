//
//  ServiceItemCard.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct ServiceItemCard: View {
    let title: String
    let price: String
    let location: String
    let address: String
    let imageName: String
    var onTap: (() -> Void)?
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "002060"))
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                Text(price)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(hex: "FF7200"))
                HStack(spacing: 6) {
                    Image(systemName: "building.2.fill")
                        .font(.system(size: 14))
                        .foregroundColor(Color(hex: "1E3A8A"))
                    
                    Text(location)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(hex: "6A6A6A"))
                }
                HStack(spacing: 6) {
                    Image(systemName: "mappin.circle.fill")
                        .font(.system(size: 14))
                        .foregroundColor(Color(hex: "64748B"))
                    
                    Text(address)
                        .font(.system(size: 12))
                        .foregroundColor(Color(hex: "BEBEBE"))
                }
            }.padding(.leading, 21).padding(.vertical, 12)
            Spacer()
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 120)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .frame(minHeight: 150)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)

        
    }
}
