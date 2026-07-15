//
//  BackgroundView.swift
//  Convertisseur
//

import SwiftUI

struct BackgroundView: View {
    var body: some View {
        GeometryReader { geo in
            Image("bg")
                .resizable()
                .scaledToFill()
                .frame(width: geo.size.width, height: geo.size.height)
                .clipped()
                .overlay {
                    LinearGradient(
                        colors: [
                            Color.black.opacity(0.15),
                            Color.black.opacity(0.35)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    BackgroundView()
}
