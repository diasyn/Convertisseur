//
//  HomeView.swift
//  Convertisseur
//

import SwiftUI

struct HomeView: View {
    @State private var selectedType: ConversionType?
    @State private var appeared = false

    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView()

                VStack(spacing: 0) {
                    Spacer(minLength: 48)

                    Text("Convertisseur")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .shadow(color: .black.opacity(0.25), radius: 8, y: 4)
                        .opacity(appeared ? 1 : 0)
                        .offset(y: appeared ? 0 : -12)

                    Spacer(minLength: 36)

                    VStack(spacing: 28) {
                        ForEach(Array(ConversionType.allCases.enumerated()), id: \.element.id) { index, type in
                            CategoryCard(type: type) {
                                selectedType = type
                            }
                            .opacity(appeared ? 1 : 0)
                            .offset(y: appeared ? 0 : 24)
                            .animation(
                                .spring(response: 0.55, dampingFraction: 0.82)
                                    .delay(0.08 * Double(index)),
                                value: appeared
                            )
                        }
                    }
                    .padding(.horizontal, 20)

                    Spacer()
                    Spacer()
                }
            }
            .navigationDestination(item: $selectedType) { type in
                ConvertView(type: type)
            }
            .onAppear {
                withAnimation(.easeOut(duration: 0.45)) {
                    appeared = true
                }
            }
        }
        .tint(.white)
    }
}

#Preview {
    HomeView()
}
