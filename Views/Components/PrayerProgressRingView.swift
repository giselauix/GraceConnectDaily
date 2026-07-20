//
//  PrayerProgressRingView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct PrayerProgressRingView: View {

    let answeredCount: Int
    let totalCount: Int

    @State private var animatedProgress = 0.0

    private var progress: Double {
        guard totalCount > 0 else {
            return 0
        }

        return Double(answeredCount) / Double(totalCount)
    }

    private var percentageText: String {
        "\(Int(progress * 100))%"
    }

    var body: some View {
        VStack(spacing: 14) {

            ZStack {

                Circle()
                    .stroke(
                        Color.secondary.opacity(0.18),
                        lineWidth: 14
                    )

                Circle()
                    .trim(from: 0, to: animatedProgress)
                    .stroke(
                        AngularGradient(
                            colors: [
                                .blue,
                                .purple,
                                .blue
                            ],
                            center: .center
                        ),
                        style: StrokeStyle(
                            lineWidth: 14,
                            lineCap: .round
                        )
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(
                        .easeOut(duration: 1),
                        value: animatedProgress
                    )

                VStack(spacing: 4) {
                    Text(percentageText)
                        .font(.title)
                        .fontWeight(.bold)

                    Text("Answered")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 145, height: 145)

            Text("\(answeredCount) of \(totalCount) prayers")
                .font(.subheadline)
                .fontWeight(.medium)

            Text(progressMessage)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(.secondarySystemBackground))
                .shadow(
                    color: .black.opacity(0.07),
                    radius: 8,
                    x: 0,
                    y: 4
                )
        }
        .onAppear {
            animatedProgress = progress
        }
        .onChange(of: progress) { _, newValue in
            animatedProgress = newValue
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(
            "\(answeredCount) of \(totalCount) prayers answered"
        )
    }

    private var progressMessage: String {
        if totalCount == 0 {
            return "Add your first prayer to begin your journey."
        }

        switch progress {
        case 0:
            return "Every prayer is an opportunity to trust God."
        case 0..<0.5:
            return "Keep praying and remain hopeful."
        case 0.5..<1:
            return "You are seeing meaningful progress."
        default:
            return "Celebrate God's faithfulness."
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        PrayerProgressRingView(
            answeredCount: 7,
            totalCount: 10
        )

        PrayerProgressRingView(
            answeredCount: 0,
            totalCount: 0
        )
    }
    .padding()
}