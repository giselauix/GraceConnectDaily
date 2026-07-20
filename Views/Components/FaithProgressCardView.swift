//
//  FaithProgressCardView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct FaithProgressCardView: View {

    let activeCount: Int
    let answeredCount: Int
    let importantCount: Int

    var body: some View {
        VStack(spacing: GraceTheme.largeSpacing) {

            GraceSectionTitle(
                title: "Growing in Faith",
                subtitle: "Every prayer is part of your journey.",
                icon: "leaf"
            )

            PrayerProgressRingView(
                answeredCount: answeredCount,
                totalCount: activeCount + answeredCount
            )

            HStack(spacing: 12) {
                statistic(
                    value: activeCount,
                    title: "Active",
                    icon: "hands.sparkles",
                    color: GraceTheme.softBlue
                )

                statistic(
                    value: answeredCount,
                    title: "Answered",
                    icon: "checkmark.circle",
                    color: GraceTheme.olive
                )

                statistic(
                    value: importantCount,
                    title: "Important",
                    icon: "heart",
                    color: GraceTheme.warmGold
                )
            }
        }
        .graceCard()
    }

    private func statistic(
        value: Int,
        title: String,
        icon: String,
        color: Color
    ) -> some View {
        VStack(spacing: 7) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(color)

            Text("\(value)")
                .font(.title2.bold())
                .foregroundStyle(GraceTheme.primaryText)

            Text(title)
                .font(.caption)
                .foregroundStyle(GraceTheme.secondaryText)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(color.opacity(0.10))
        )
    }
}

#Preview {
    FaithProgressCardView(
        activeCount: 7,
        answeredCount: 12,
        importantCount: 3
    )
    .padding()
    .background(GraceTheme.peacefulGradient)
}
