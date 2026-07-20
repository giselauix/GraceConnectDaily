//
//  GraceTheme.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

enum GraceTheme {

    // MARK: - Main Colors

    static let background = Color(
        red: 0.97,
        green: 0.96,
        blue: 0.91
    )

    static let secondaryBackground = Color(
        red: 0.92,
        green: 0.94,
        blue: 0.88
    )

    static let cardBackground = Color(
        red: 1.00,
        green: 0.99,
        blue: 0.96
    )

    static let sage = Color(
        red: 0.42,
        green: 0.53,
        blue: 0.39
    )

    static let deepSage = Color(
        red: 0.24,
        green: 0.34,
        blue: 0.23
    )

    static let softBlue = Color(
        red: 0.55,
        green: 0.68,
        blue: 0.72
    )

    static let lavender = Color(
        red: 0.66,
        green: 0.61,
        blue: 0.72
    )

    static let warmGold = Color(
        red: 0.79,
        green: 0.65,
        blue: 0.35
    )

    static let olive = Color(
        red: 0.46,
        green: 0.52,
        blue: 0.30
    )

    // MARK: - Text Colors

    static let primaryText = Color(
        red: 0.18,
        green: 0.23,
        blue: 0.17
    )

    static let secondaryText = Color(
        red: 0.39,
        green: 0.43,
        blue: 0.36
    )

    static let lightText = Color.white.opacity(0.95)

    // MARK: - Gradients

    static let peacefulGradient = LinearGradient(
        colors: [
            background,
            secondaryBackground,
            softBlue.opacity(0.18)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let faithGradient = LinearGradient(
        colors: [
            sage,
            deepSage
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let lightGradient = LinearGradient(
        colors: [
            warmGold.opacity(0.28),
            cardBackground,
            sage.opacity(0.10)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    // MARK: - Layout

    static let screenPadding: CGFloat = 20
    static let cardPadding: CGFloat = 18
    static let cardCornerRadius: CGFloat = 24
    static let buttonCornerRadius: CGFloat = 16
    static let smallSpacing: CGFloat = 8
    static let mediumSpacing: CGFloat = 16
    static let largeSpacing: CGFloat = 24

    // MARK: - Shadows

    static let shadowColor = deepSage.opacity(0.10)
    static let shadowRadius: CGFloat = 14
    static let shadowY: CGFloat = 6
}

struct GraceCardModifier: ViewModifier {

    func body(content: Content) -> some View {
        content
            .padding(GraceTheme.cardPadding)
            .background(
                RoundedRectangle(
                    cornerRadius: GraceTheme.cardCornerRadius,
                    style: .continuous
                )
                .fill(GraceTheme.cardBackground)
            )
            .overlay(
                RoundedRectangle(
                    cornerRadius: GraceTheme.cardCornerRadius,
                    style: .continuous
                )
                .stroke(
                    GraceTheme.sage.opacity(0.10),
                    lineWidth: 1
                )
            )
            .shadow(
                color: GraceTheme.shadowColor,
                radius: GraceTheme.shadowRadius,
                x: 0,
                y: GraceTheme.shadowY
            )
    }
}

extension View {

    func graceCard() -> some View {
        modifier(GraceCardModifier())
    }
}

struct GraceSectionTitle: View {

    let title: String
    var subtitle: String? = nil
    var icon: String? = nil

    var body: some View {
        HStack(alignment: .top, spacing: 12) {

            if let icon {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(GraceTheme.sage)
                    .frame(width: 34, height: 34)
                    .background(
                        Circle()
                            .fill(GraceTheme.sage.opacity(0.12))
                    )
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(GraceTheme.primaryText)

                if let subtitle {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(GraceTheme.secondaryText)
                }
            }

            Spacer()
        }
    }
}

struct GracePrimaryButtonStyle: ButtonStyle {

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(GraceTheme.lightText)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(
                RoundedRectangle(
                    cornerRadius: GraceTheme.buttonCornerRadius,
                    style: .continuous
                )
                .fill(GraceTheme.faithGradient)
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .opacity(configuration.isPressed ? 0.88 : 1)
            .animation(
                .easeOut(duration: 0.18),
                value: configuration.isPressed
            )
    }
}
