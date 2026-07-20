//
//  PrayerDetailView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI
import SwiftData

// MARK: - Prayer Detail View

struct PrayerDetailView: View {

    @Environment(\.dismiss)
    private var dismiss

    @Environment(\.modelContext)
    private var modelContext

    @Bindable var prayer: PrayerRequest

    @StateObject
    private var viewModel = PrayerViewModel()

    @State private var showingDeleteConfirmation = false

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 24) {

                statusSection

                prayerSection

                notesSection

                actionButtons

            }
            .padding()

        }
        .navigationTitle(prayer.title)
        .navigationBarTitleDisplayMode(.inline)

        .confirmationDialog(
            "Delete Prayer?",
            isPresented: $showingDeleteConfirmation
        ) {

            Button(
                "Delete",
                role: .destructive
            ) {

                viewModel.deletePrayer(
                    prayer,
                    context: modelContext
                )

                dismiss()

            }

        }

    }

}

// MARK: Sections

extension PrayerDetailView {

    private var statusSection: some View {

        VStack(alignment: .leading, spacing: 10) {

            Label(
                prayer.status.rawValue,
                systemImage: prayer.status.iconName
            )
            .font(.headline)

            Text(prayer.prayerDate, style: .date)
                .foregroundStyle(.secondary)

            if prayer.isImportant {

                Label(
                    "Important Prayer",
                    systemImage: "star.fill"
                )
                .foregroundStyle(.orange)

            }

        }

    }

    private var prayerSection: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text("Prayer")

                .font(.headline)

            Text(prayer.title)

        }

    }

    private var notesSection: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text("Notes")

                .font(.headline)

            Text(prayer.notes)

        }

    }

    private var actionButtons: some View {

        VStack(spacing: 16) {

            Button {

                viewModel.toggleAnswered(
                    prayer,
                    context: modelContext
                )

            } label: {

                Label(

                    prayer.isAnswered
                    ? "Mark Active"
                    : "Mark Answered",

                    systemImage:
                    prayer.isAnswered
                    ? "arrow.uturn.backward.circle"
                    : "checkmark.circle"

                )

                .frame(maxWidth: .infinity)

            }

            .buttonStyle(.borderedProminent)

            Button(
                "Delete Prayer",
                role: .destructive
            ) {

                showingDeleteConfirmation = true

            }

        }

    }

}

#Preview {

    NavigationStack {

        PrayerDetailView(

            prayer: PrayerRequest.sampleData[0]

        )

    }

}