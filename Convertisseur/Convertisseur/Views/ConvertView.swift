//
//  ConvertView.swift
//  Convertisseur
//

import SwiftUI

struct ConvertView: View {
    let type: ConversionType

    @Environment(\.dismiss) private var dismiss
    @State private var inputText = ""
    @State private var isReversed = false
    @FocusState private var fieldFocused: Bool

    private var resultText: String {
        let normalized = inputText.replacingOccurrences(of: ",", with: ".")
        guard let value = Double(normalized), !normalized.isEmpty else {
            return "—"
        }
        return Converter.convert(value, type: type, reversed: isReversed)
    }

    var body: some View {
        ZStack {
            BackgroundView()

            ScrollView {
                VStack(spacing: 24) {
                    header

                    inputCard
                    swapButton
                    resultCard

                    if type == .currency {
                        Text("Taux indicatif : 1 € = \(String(format: "%.2f", Converter.euroToDollarRate)) $")
                            .font(.footnote)
                            .foregroundStyle(.white.opacity(0.75))
                            .padding(.top, 4)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 40)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(10)
                        .background(Circle().fill(.white.opacity(0.18)))
                }
                .accessibilityLabel("Retour")
            }
        }
        .onAppear { fieldFocused = true }
    }

    private var header: some View {
        Text(Converter.title(for: type, reversed: isReversed))
            .font(.system(size: 28, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .shadow(color: .black.opacity(0.2), radius: 6, y: 3)
            .animation(.easeInOut(duration: 0.25), value: isReversed)
    }

    private var inputCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(type.inputPrompt)
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color(red: 0.25, green: 0.3, blue: 0.4))

            TextField("0", text: $inputText)
                .font(.system(size: 36, weight: .semibold, design: .rounded))
                .keyboardType(.decimalPad)
                .focused($fieldFocused)
                .foregroundStyle(Color(red: 0.1, green: 0.15, blue: 0.28))
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(cardBackground)
    }

    private var swapButton: some View {
        Button {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                isReversed.toggle()
            }
        } label: {
            Image("change")
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 28, height: 28)
                .foregroundStyle(.white)
                .rotationEffect(.degrees(isReversed ? 180 : 0))
                .padding(14)
                .background(
                    Circle()
                        .fill(Color(red: 0.22, green: 0.48, blue: 0.88))
                        .shadow(color: .black.opacity(0.25), radius: 8, y: 4)
                )
        }
        .accessibilityLabel("Inverser la conversion")
    }

    private var resultCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Résultat")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color(red: 0.25, green: 0.3, blue: 0.4))

            Text(resultText)
                .font(.system(size: 36, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.1, green: 0.15, blue: 0.28))
                .contentTransition(.numericText())
                .animation(.snappy, value: resultText)
                .frame(maxWidth: .infinity, alignment: .leading)
                .minimumScaleFactor(0.5)
                .lineLimit(1)
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(cardBackground)
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 20, style: .continuous)
            .fill(.white.opacity(0.95))
            .shadow(color: .black.opacity(0.16), radius: 14, y: 6)
    }
}

#Preview {
    NavigationStack {
        ConvertView(type: .temperature)
    }
}
