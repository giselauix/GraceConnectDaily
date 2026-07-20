//
//  GreetingCardView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct GreetingCardView: View {

    let userName: String
    let greeting: String
    let encouragement: String
    let date: String

    var body: some View {

        VStack(alignment: .leading, spacing: 18) {

            Text(greeting)
                .font(.title3.weight(.medium))
                .foregroundStyle(GraceTheme.secondaryText)

            Text(userName)
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(GraceTheme.primaryText)

            Text(date)
                .font(.subheadline)
                .foregroundStyle(GraceTheme.secondaryText)

            Divider()
                .overlay(GraceTheme.sage.opacity(0.20))

            Text(encouragement)
                .font(.title3)
                .italic()
                .foregroundStyle(GraceTheme.deepSage)
                .fixedSize(horizontal: false, vertical: true)

        }
        .padding(.horizontal, GraceTheme.screenPadding)
        .padding(.vertical, 10)
    }
}

#Preview {

    GreetingCardView(
        userName: "Gisela",
        greeting: "Good Morning ☀️",
        encouragement: "His mercies are new every morning.",
        date: "Monday, July 20"
    )
    .background(GraceTheme.peacefulGradient)
}