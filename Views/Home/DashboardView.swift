//
//  DashboardView.swift
//  GraceConnectDaily
//

import SwiftUI
import SwiftData

struct DashboardView: View {

    // MARK: - SwiftData

    @Query(
        sort: \PrayerRequest.createdDate,
        order: .reverse
    )
    private var prayers: [PrayerRequest]

    @Query(
        sort: \Devotion.publicationDate,
        order: .reverse
    )
    private var devotions: [Devotion]

    // MARK: - View Model

    @StateObject
    private var viewModel = DashboardViewModel()

    // MARK: - Layout

    private let statisticColumns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ZStack {
                GraceTheme.peacefulGradient
                    .ignoresSafeArea()

                ScrollView {
                    VStack(
                        alignment: .leading,
                        spacing: 24
                    ) {
                        greetingSection
                        faithProgressSection
                        todaysDevotionSection
                        reflectionSection
                        activitySection
                    }
                    .padding(
                        .horizontal,
                        GraceTheme.screenPadding
                    )
                    .padding(.top, 12)
                    .padding(.bottom, 34)
                }
                .scrollIndicators(.hidden)
            }
            .navigationTitle("GraceConnect Daily")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Greeting

private extension DashboardView {

    var greetingSection: some View {
        GreetingCardView(
            userName: "Amalia",
            greeting: viewModel.greeting(),
            encouragement: viewModel.encouragement(
                totalPrayers: prayers.count
            ),
            date: viewModel.formattedDate()
        )
    }
}

// MARK: - Faith Progress

private extension DashboardView {

    var faithProgressSection: some View {
        FaithProgressCardView(
            activeCount: activePrayerCount,
            answeredCount: answeredPrayerCount,
            importantCount: importantPrayerCount
        )
    }
}

// MARK: - Today's Devotion

private extension DashboardView {

    @ViewBuilder
    var todaysDevotionSection: some View {
        if let devotion = todaysDevotion {
            NavigationLink {
                DevotionDetailView(
                    devotion: devotion
                )
            } label: {
                VerseCardView(
                    title: "Today's Devotion",
                    verse: devotion.scriptureText.isEmpty
                        ? devotion.reflectionPreview
                        : devotion.scriptureText,
                    reference: devotion.scriptureReference
                )
            }
            .buttonStyle(.plain)
        } else {
            VerseCardView(
                title: "Today's Devotion",
                verse: """
                Add your first devotion to begin your daily journey with God.
                """,
                reference: "GraceConnect Daily"
            )
        }
    }
}

// MARK: - Reflection

private extension DashboardView {

    var reflectionSection: some View {
        ReflectionCardView(
            reflection: """
            God does not ask you to carry tomorrow's burdens today. \
            Trust Him with the next step and rest in His presence.
            """
        )
    }
}

// MARK: - Activity

private extension DashboardView {

    var activitySection: some View {
        VStack(
            alignment: .leading,
            spacing: GraceTheme.mediumSpacing
        ) {
            GraceSectionTitle(
                title: "Your Activity",
                icon: "chart.bar"
            )

            LazyVGrid(
                columns: statisticColumns,
                spacing: 14
            ) {
                StatisticCardView(
                    title: "Active",
                    value: "\(activePrayerCount)",
                    systemImage: "hands.sparkles",
                    color: GraceTheme.softBlue
                )

                StatisticCardView(
                    title: "Answered",
                    value: "\(answeredPrayerCount)",
                    systemImage: "checkmark.circle",
                    color: GraceTheme.olive
                )

                StatisticCardView(
                    title: "Important",
                    value: "\(importantPrayerCount)",
                    systemImage: "heart",
                    color: GraceTheme.warmGold
                )

                StatisticCardView(
                    title: "Devotions",
                    value: "\(devotions.count)",
                    systemImage: "book.closed",
                    color: GraceTheme.lavender
                )
            }
        }
        .graceCard()
    }
}

// MARK: - Computed Data

private extension DashboardView {

    var todaysDevotion: Devotion? {
        devotions.first
    }

    var activePrayerCount: Int {
        prayers.filter { prayer in
            !prayer.isAnswered
        }
        .count
    }

    var answeredPrayerCount: Int {
        prayers.filter { prayer in
            prayer.isAnswered
        }
        .count
    }

    var importantPrayerCount: Int {
        prayers.filter { prayer in
            prayer.isImportant
        }
        .count
    }
}

// MARK: - Preview

#Preview {
    DashboardView()
        .modelContainer(
            PersistenceController.preview.container
        )
}
