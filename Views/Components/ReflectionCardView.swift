//
//  ReflectionCardView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct ReflectionCardView: View {

    let reflection: String

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            GraceSectionTitle(
                title: "Daily Reflection",
                icon: "sparkles"
            )

            Text(reflection)
                .font(.body)
                .foregroundStyle(GraceTheme.primaryText)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(4)

        }
        .graceCard()
    }
}

#Preview {
    ReflectionCardView(
        reflection: "God doesn't ask you to carry tomorrow's burdens today. Trust Him with the next step."
    )
    .padding()
    .background(GraceTheme.peacefulGradient)
}