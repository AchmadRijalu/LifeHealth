//
//  InfoCard.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct InfoCard: View {
    let title: String
    let subtitle: String
    let buttonTitle: String
    let imageName: String
    let backgroundColor: Color
    var onButtonTap: (() -> Void)?

    var body: some View {
        ZStack(alignment: .trailing) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text(title)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(Color(hex: "002060"))

                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(Color(hex: "597393"))
                        .lineLimit(2)

                    Button(action: {
                        onButtonTap?()
                    }) {
                        Text(buttonTitle)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color(hex: "002060"))
                            .cornerRadius(6)
                    }
                    .padding(.top, 4)
                }
                Spacer()
            }
            .padding(16)
            .background(backgroundColor)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
            .frame(minHeight: 131)
            Image(imageName)
                .resizable()
                .frame(width: 140, height: 140)
                .offset(x: 15, y: -36)
        }
        .padding(.trailing, 16)
    }
}

