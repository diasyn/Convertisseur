//
//  CategoryCard.swift
//  Convertisseur
//

import SwiftUI

struct CategoryCard: View {
    let type: ConversionType
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Text(type.rawValue)
                    .font(.system(size: 28, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color(red: 0.12, green: 0.18, blue: 0.32))
                    .frame(maxWidth: .infinity, alignment: .leading)

                Image(type.iconName)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 44, height: 44)
                    .foregroundStyle(Color(red: 0.18, green: 0.42, blue: 0.78))
            }
            .padding(.horizontal, 22)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.white.opacity(0.95))
                    .shadow(color: .black.opacity(0.18), radius: 12, y: 6)
            )
            .scaleEffect(isPressed ? 0.97 : 1)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(.easeOut(duration: 0.15)) { isPressed = true }
                }
                .onEnded { _ in
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                        isPressed = false
                    }
                }
        )
        .accessibilityLabel(type.rawValue)
    }
}

#Preview {
    ZStack {
        Color.blue
        CategoryCard(type: .currency) {}
            .padding()
    }
}
