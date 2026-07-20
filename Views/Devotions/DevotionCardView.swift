//
//  DevotionCardView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct DevotionCardView: View {

    let devotion: Devotion

    var body: some View {

        VStack(alignment: .leading, spacing: 16) {

            // Category
            HStack {

                Label(
                    devotion.category.rawValue,
                    systemImage: devotion.category.iconName
                )
                .font(.caption.weight(.semibold))
                .foregroundStyle(GraceTheme.sage)

                Spacer()

                if devotion.isFavorite {
                    Image(systemName: "heart.fill")
                        .foregroundStyle(.red)
                }
            }

            // Title

            Text(devotion.title)
                .font(.title3.bold())
                .foregroundStyle(GraceTheme.primaryText)

            // Scripture

            Text(devotion.scriptureReference)
                .font(.headline)
                .foregroundStyle(GraceTheme.softBlue)

            // Reflection Preview

            Text(devotion.reflectionPreview)
                .font(.body)
                .foregroundStyle(.secondary)
                .lineLimit(3)

            Divider()

            HStack {

                Text(devotion.author)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Spacer()

                if devotion.isCompleted {

                    Label("Completed", systemImage: "checkmark.circle.fill")
                        .font(.caption)
                        .foregroundStyle(GraceTheme.olive)

                } else {

                    Label("Read More", systemImage: "arrow.right.circle")
                        .font(.caption)
                        .foregroundStyle(GraceTheme.softBlue)
                }
            }
        }
        .graceCard()
    }
}

#Preview {

    DevotionCardView(
        devotion: Devotion.sampleData.first!
    )
    .padding()
    .background(GraceTheme.peacefulGradient)
}