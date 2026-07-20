//
//  DevotionListView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI
import SwiftData

struct DevotionListView: View {

    // MARK: - SwiftData

    @Environment(\.modelContext)
    private var modelContext

    @Query(
        sort: \Devotion.publicationDate,
        order: .reverse
    )
    private var devotions: [Devotion]

    // MARK: - State

    @State
    private var searchText = ""

    @State
    private var selectedCategory: DevotionCategory?

    // MARK: - Filtered Data

    private var filteredDevotions: [Devotion] {
        devotions.filter { devotion in
            let matchesSearch =
                searchText.isEmpty ||
                devotion.title.localizedCaseInsensitiveContains(searchText) ||
                devotion.scriptureReference.localizedCaseInsensitiveContains(searchText) ||
                devotion.reflectionText.localizedCaseInsensitiveContains(searchText)

            let matchesCategory =
                selectedCategory == nil ||
                devotion.category == selectedCategory

            return matchesSearch && matchesCategory
        }
    }

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ZStack {
                GraceTheme.peacefulGradient
                    .ignoresSafeArea()

                Group {
                    if devotions.isEmpty {
                        emptyState
                    } else {
                        devotionContent
                    }
                }
            }
            .navigationTitle("Devotions")
            .navigationBarTitleDisplayMode(.large)
            .searchable(
                text: $searchText,
                prompt: "Search devotions"
            )
            .toolbar {
                ToolbarItem(
                    placement: .topBarTrailing
                ) {
                    Menu {
                        Button {
                            selectedCategory = nil
                        } label: {
                            Label(
                                "All Categories",
                                systemImage: selectedCategory == nil
                                    ? "checkmark"
                                    : "square.grid.2x2"
                            )
                        }

                        Divider()

                        ForEach(DevotionCategory.allCases) { category in
                            Button {
                                selectedCategory = category
                            } label: {
                                Label(
                                    category.rawValue,
                                    systemImage: category.iconName
                                )
                            }
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }
                    .accessibilityLabel("Filter devotions")
                }
            }
        }
    }
}

// MARK: - Devotion Content

private extension DevotionListView {

    var devotionContent: some View {
        ScrollView {
            LazyVStack(spacing: 18) {

                if let selectedCategory {
                    selectedFilterHeader(
                        category: selectedCategory
                    )
                }

                if filteredDevotions.isEmpty {
                    ContentUnavailableView.search(
                        text: searchText
                    )
                    .padding(.top, 60)
                } else {
                    ForEach(filteredDevotions) { devotion in
                        NavigationLink {
                            DevotionDetailView(
                                devotion: devotion
                            )
                        } label: {
                            DevotionCardView(
                                devotion: devotion
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, GraceTheme.screenPadding)
            .padding(.top, 12)
            .padding(.bottom, 34)
        }
        .scrollIndicators(.hidden)
    }
}

// MARK: - Selected Filter

private extension DevotionListView {

    func selectedFilterHeader(
        category: DevotionCategory
    ) -> some View {
        HStack {
            Label(
                category.rawValue,
                systemImage: category.iconName
            )
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(GraceTheme.sage)

            Spacer()

            Button("Clear") {
                selectedCategory = nil
            }
            .font(.subheadline.weight(.semibold))
        }
        .padding(.horizontal, 4)
    }
}

// MARK: - Empty State

private extension DevotionListView {

    var emptyState: some View {
        ContentUnavailableView {
            Label(
                "No Devotions Yet",
                systemImage: "book.closed"
            )
        } description: {
            Text(
                "Add the starter devotions to begin reading."
            )
        } actions: {
            Button("Add Sample Devotions") {
                addSampleDevotions()
            }
            .buttonStyle(GracePrimaryButtonStyle())
        }
    }

    func addSampleDevotions() {
        for devotion in Devotion.sampleData {
            modelContext.insert(devotion)
        }

        do {
            try modelContext.save()
        } catch {
            print(
                "Unable to save sample devotions: \(error.localizedDescription)"
            )
        }
    }
}

// MARK: - Preview

#Preview {
    DevotionListView()
        .modelContainer(
            PersistenceController.preview.container
        )
}