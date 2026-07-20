//
//  PrayerListView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI
import SwiftData

// MARK: - Prayer List View

/// Displays all prayer requests saved by the user.
struct PrayerListView: View {

    @Environment(\.modelContext)
    private var modelContext

    @Query(sort: \PrayerRequest.createdDate, order: .reverse)
    private var prayers: [PrayerRequest]

    @StateObject
    private var viewModel = PrayerViewModel()

    var body: some View {

        NavigationStack {

            Group {

                if filteredPrayers.isEmpty {

                    emptyState

                } else {

                    ScrollView {

                        LazyVStack(spacing: 16) {

                            ForEach(filteredPrayers) { prayer in

                                PrayerCardView(

                                    prayer: prayer,

                                    onToggleAnswered: {

                                        viewModel.toggleAnswered(

                                            prayer,

                                            context: modelContext

                                        )

                                    },

                                    onDelete: {

                                        viewModel.deletePrayer(

                                            prayer,

                                            context: modelContext

                                        )

                                    }

                                )

                            }

                        }

                        .padding()

                    }

                }

            }

            .navigationTitle("Prayer Journal")

            .searchable(

                text: $viewModel.searchText,

                prompt: "Search prayers"

            )

            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {

                    Button {

                        viewModel.showingAddPrayer = true

                    } label: {

                        Image(systemName: "plus")

                    }

                }

            }

            .sheet(isPresented: $viewModel.showingAddPrayer) {

                AddPrayerView()

            }

        }

    }

}

// MARK: Computed Properties

extension PrayerListView {

    private var filteredPrayers: [PrayerRequest] {

        viewModel.filteredPrayers(

            from: prayers

        )

    }

}

// MARK: Empty State

extension PrayerListView {

    private var emptyState: some View {

        VStack(spacing: 20) {

            Spacer()

            Image(systemName: "hands.sparkles")

                .font(.system(size: 70))

                .foregroundStyle(.blue)

            Text("No Prayer Requests")

                .font(.title2)

                .bold()

            Text("Tap the + button to add your first prayer.")

                .foregroundStyle(.secondary)

                .multilineTextAlignment(.center)

            Spacer()

        }

        .padding()

    }

}

#Preview {

    PrayerListView()

}