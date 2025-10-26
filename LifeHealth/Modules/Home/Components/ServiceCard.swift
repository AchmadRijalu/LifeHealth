//
//  ServiceCard.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

enum ServiceCardImagePosition {
    case leading
    case trailing
}

struct ServiceCard: View {
    let title: String
    let subtitle: String
    let actionTitle: String
    let imageName: String
    let imagePosition: ServiceCardImagePosition
    var onActionTap: (() -> Void)?
    
    var body: some View {
        ZStack(alignment: .center) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
            HStack {
                if imagePosition == .leading {
                    Spacer(minLength: 0)
                }
                VStack(alignment: .leading, spacing: 6) {
                    Text(title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Color(hex: "002060"))
                    
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(Color(hex: "597393"))
                        .lineLimit(2)
                    
                    Button(action: { onActionTap?() }) {
                        HStack(spacing: 4) {
                            Text(actionTitle)
                                .font(.system(size: 13, weight: .semibold))
                            Image("arrow-right-image")
                        }
                        .foregroundColor(Color(hex: "002060"))
                    }
                    .padding(.top, 10)
                }
                .padding(16)
                
                if imagePosition == .trailing {
                    Spacer(minLength: 0)
                }
            }
            .frame(height: 130)
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .offset(
                    x: imagePosition == .trailing ? 100 : -100,
                    y: -36
                )
                .zIndex(1)
        }
        .frame(height: 130)
        .padding(.horizontal, 8)
    }
}


