//
//  StatisticCardView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct StatisticCardView: View {

    let title: String
    let value: String
    let systemImage: String
    let color: Color

    var body: some View {

        VStack(spacing: 12) {

            Image(systemName: systemImage)
                .font(.system(size: 28))
                .foregroundStyle(color)

            Text(value)
                .font(.largeTitle)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.08),
                radius: 5,
                x: 0,
                y: 2)
    }
}

#Preview {
    StatisticCardView(
        title: "Active",
        value: "12",
        systemImage: "hands.sparkles.fill",
        color: .blue
    )
    .padding()
}